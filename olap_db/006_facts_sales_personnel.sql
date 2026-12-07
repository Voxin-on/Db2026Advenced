do $$
begin

	begin

		drop table if exists fact_sales;
		drop sequence if exists seq_fact_sales;

	exception when others then
		raise notice 'ошибка при удалении таблицы продаж: %', sqlerrm;
		raise;
	end;



	begin

		create sequence seq_fact_sales;

		create table fact_sales
		(
			id bigint not null primary key default nextval('public.seq_fact_sales'),
			company_id bigint not null,
			storage_id bigint not null,
			product_id bigint not null,
			category_id bigint not null,
			quantity numeric(18, 4) not null,
			amount numeric(18, 2) not null,
			date_add timestamp not null default now(),
			time_id bigint not null
		);

		comment on table fact_sales is 'Факты: продажи';
		comment on column fact_sales.id is 'Уникальный код';
		comment on column fact_sales.company_id is 'Код организации';
		comment on column fact_sales.storage_id is 'Код склада';
		comment on column fact_sales.product_id is 'Код номенклатуры';
		comment on column fact_sales.category_id is 'Код группы номенклатуры';
		comment on column fact_sales.quantity is 'Количество';
		comment on column fact_sales.amount is 'Выручка';
		comment on column fact_sales.date_add is 'Дата вставки';
		comment on column fact_sales.time_id is 'Код временного отрезка';

	exception when others then
		raise notice 'ошибка при создании таблицы продаж: %', sqlerrm;
		raise;
	end;



	begin

		alter table fact_sales add foreign key (company_id) references dim_companies (id);
		alter table fact_sales add foreign key (storage_id) references dim_storages (id);
		alter table fact_sales add foreign key (product_id) references dim_products (id);
		alter table fact_sales add foreign key (category_id) references dim_categories (id);
		alter table fact_sales add foreign key (time_id) references dim_time (code);

	exception when others then
		raise notice 'ошибка при создании связей продаж: %', sqlerrm;
		raise;
	end;



	begin

		drop table if exists fact_personnel;
		drop sequence if exists seq_fact_personnel;

	exception when others then
		raise notice 'ошибка при удалении таблицы персонала: %', sqlerrm;
		raise;
	end;



	begin

		create sequence seq_fact_personnel;

		create table fact_personnel
		(
			id bigint not null primary key default nextval('public.seq_fact_personnel'),
			personnel_id bigint not null,
			hours numeric(18, 2) not null,
			amount numeric(18, 2) not null,
			date_add timestamp not null default now(),
			time_id bigint not null
		);

		comment on table fact_personnel is 'Факты: персонал';
		comment on column fact_personnel.id is 'Уникальный код';
		comment on column fact_personnel.personnel_id is 'Код сотрудника';
		comment on column fact_personnel.hours is 'Отработано часов';
		comment on column fact_personnel.amount is 'Сумма зарплаты';
		comment on column fact_personnel.date_add is 'Дата вставки';
		comment on column fact_personnel.time_id is 'Код временного отрезка';

	exception when others then
		raise notice 'ошибка при создании таблицы персонала: %', sqlerrm;
		raise;
	end;



	begin

		alter table fact_personnel add foreign key (personnel_id) references dim_personnel (id);
		alter table fact_personnel add foreign key (time_id) references dim_time (code);

	exception when others then
		raise notice 'ошибка при создании связей персонала: %', sqlerrm;
		raise;
	end;


	commit;
end $$;
