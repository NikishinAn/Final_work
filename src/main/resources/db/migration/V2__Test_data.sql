-- Заполнение музыкальных товаров
INSERT INTO product (description, price, quantity, category) VALUES
    ('Fender Stratocaster Electric Guitar', 999.99, 50, 'Guitars'),
    ('Gibson Les Paul Standard', 2499.99, 30, 'Guitars'),
    ('Yamaha C40 Classical Guitar', 199.99, 20, 'Guitars'),
    ('Roland FP-30X Digital Piano', 799.99, 15, 'Keyboards'),
    ('Shure SM58 Dynamic Microphone', 99.99, 100, 'Microphones'),
    ('Audio-Technica ATH-M50x Headphones', 149.99, 75, 'Headphones'),
    ('Korg Minilogue XD Synthesizer', 599.99, 40, 'Synthesizers'),
    ('Pearl Export Drum Set', 699.99, 25, 'Drums'),
    ('Boss Katana-50 Guitar Amplifier', 249.99, 60, 'Amplifiers'),
    ('Focusrite Scarlett 2i2 Audio Interface', 169.99, 10, 'Audio Interfaces')
ON CONFLICT (id) DO NOTHING;

-- Заполнение клиентов
INSERT INTO customer (first_name, last_name, phone, email) VALUES
    ('Jimmy', 'Hendrix', '+79161234567', 'jimmy.hendrix@mail.ru'),
    ('Janis', 'Joplin', '+79167654321', 'janis.joplin@mail.ru'),
    ('Freddie', 'Mercury', '+79169998877', 'freddie.mercury@mail.ru'),
    ('Haruki', 'Yamamoto', '+79165554433', 'haruki.yamamoto@mail.ru'),
    ('Kurt', 'Cobain', '+79162223344', 'kurt.cobain@mail.ru'),
    ('Amy', 'Winehouse', '+79163334455', 'amy.winehouse@mail.ru'),
    ('Yuki', 'Tanaka', '+79164445566', 'yuki.tanaka@mail.ru'),
    ('Stevie', 'Nicks', '+79165556677', 'stevie.nicks@mail.ru'),
    ('David', 'Bowie', '+79166667788', 'david.bowie@mail.ru'),
    ('Tim', 'Henson', '+79167778899', 'polyphia_the_best@mail.ru')
ON CONFLICT (id) DO NOTHING;

-- Заполнение заказов
INSERT INTO orders (product_id, customer_id, order_date, quantity, status_id, total_amount) VALUES
    (1, 1, CURRENT_TIMESTAMP - INTERVAL '5 days', 1, 4, 999.99),
    (3, 2, CURRENT_TIMESTAMP - INTERVAL '4 days', 1, 3, 199.99),
    (5, 3, CURRENT_TIMESTAMP - INTERVAL '3 days', 2, 2, 199.98),
    (2, 4, CURRENT_TIMESTAMP - INTERVAL '2 days', 1, 1, 2499.99),
    (7, 5, CURRENT_TIMESTAMP - INTERVAL '1 day', 1, 1, 599.99),
    (9, 6, CURRENT_TIMESTAMP, 1, 1, 249.99),
    (4, 7, CURRENT_TIMESTAMP - INTERVAL '6 days', 1, 4, 799.99),
    (6, 8, CURRENT_TIMESTAMP - INTERVAL '7 days', 3, 4, 449.97),
    (8, 9, CURRENT_TIMESTAMP - INTERVAL '8 days', 1, 3, 699.99),
    (10, 10, CURRENT_TIMESTAMP - INTERVAL '9 days', 1, 2, 169.99)
ON CONFLICT (id) DO NOTHING;