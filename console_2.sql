create database  HotelDB;
create schema hotel;
create table hotel.roomType (
    room_type_id serial primary key ,
    type_name varchar(50) not null unique,
    price_per_night numeric(10,2) check ( price_per_night > 0 ),
    max_capacity int check (max_capacity > 0 )
);
create table hotel.rooms (
    room_id serial primary key ,
    room_number varchar(10) not null unique ,
    room_type_id int references hotel.roomType(room_type_id),
    status varchar(20) check ( status in ('avalilable','occupied','maintenance') )
);
create table hotel.customer (
    customer_id serial primary key ,
    full_name varchar(100) not null ,
    email varchar(100) unique not null ,
    phone varchar(15) not null
);
create table hotel.booking (
    booking_id serial primary key ,
    customer_id int references hotel.customer(customer_id) ,
    room_id int references hotel.rooms(room_id) ,
    check_in date not null ,
    check_out date not null ,
    status varchar(20) check ( status in ('pending', 'confirmed', 'cancelled') )
);
create table hotel.payments (
   payment_id serial primary key ,
    booking_id int references hotel.booking(booking_id),
    amount numeric(10,2) check ( amount >0 ),
    payment_date date not null,
    method varchar(20) check ( method in ('credit','card','cash', 'bank transfer') )
);
