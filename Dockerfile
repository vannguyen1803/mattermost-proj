# 1. Chọn hệ điều hành nền (Base Image)
FROM ubuntu:22.04

# 2. Cài đặt các gói cần thiết
RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# 3. Tạo thư mục làm việc bên trong container
WORKDIR /mattermost

# 4. Copy mã nguồn hoặc file thực thi từ máy bạn (hoặc từ CI) vào container
# Ví dụ: Copy file binary của mattermost đã được CI build xong
#COPY ./bin/mattermost /mattermost/bin/

# 5. Mở cổng để truy cập (Mattermost mặc định chạy port 8065)
EXPOSE 8065

# 6. Lệnh để chạy ứng dụng khi container khởi động
CMD ["./bin/mattermost"]