# log_archive_tool
My Project on Github

https://roadmap.sh/projects/log-archive-tool


Mô tả
1) Nhận tham số từ CLI

Bạn cần đọc đối số người dùng truyền vào:
log-archive <log-directory>
Trong shell script, thư mục log sẽ là $1.

2) Kiểm tra tham số hợp lệ

Cần kiểm tra:
có truyền tham số hay chưa
thư mục đó có tồn tại không
Ví dụ:

if [ -z "$1" ]; then
  echo "Usage: $0 <log-directory>"
  exit 1
fi

if [ ! -d "$1" ]; then
  echo "Directory does not exist: $1"
  exit 1
fi

3) Tạo thư mục chứa archive
Đề yêu cầu lưu vào một thư mục mới. Bạn có thể tạo thư mục như:

archive_dir="./archived_logs"
mkdir -p "$archive_dir"

4) Tạo tên file có ngày giờ
Theo ảnh, format mong muốn kiểu:

logs_archive_20240816_100648.tar.gz

Trong shell:

timestamp=$(date +"%Y%m%d_%H%M%S")
archive_file="logs_archive_${timestamp}.tar.gz"

5) Nén thư mục log bằng tar
Dùng:
tar -czf "$archive_dir/$archive_file" -C "$(dirname "$1")" "$(basename "$1")"

Ý nghĩa:
-c: tạo archive
-z: nén gzip
-f: đặt tên file output

Cách dùng -C giúp archive không bị lưu cả đường dẫn tuyệt đối dài dòng.

6) Ghi lịch sử archive vào file log
Đề yêu cầu log ngày giờ archive vào file. Làm như sau:

log_file="$archive_dir/archive_log.txt"
echo "$(date +"%Y-%m-%d %H:%M:%S") - Archived $1 to $archive_dir/$archive_file" >> "$log_file"

------------------------------------------------------------------------------------
Để test 
thienminh@Laptop-MinhThien:~/Project/log_archive_tool$ ./log-archive.sh /var/log

----

thienminh@Laptop-MinhThien:~/Project/log_archive_tool$ ls
archived_logs  log-archive.sh  README.md
--> Archived /var/log to ./archived_logs/logs_archive_20260329_213434.tar.gz
