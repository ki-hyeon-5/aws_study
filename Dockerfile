FROM ubuntu:20.04

# ENV DEBIAN_FRONTEND=noninteractive = 비대화형 모드
# apt update이런거 했을 때 y/n 시간대 설정 같은거 받지 않게 함
# ENV TZ=Asia/Tokyo = 시간대를 도쿄시를 기준으로함
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Tokyo

# 업데이트 및 아파치 설치, 캐시 삭제
RUN apt-get update && \
    apt-get install -y apache2 && \
    rm -rf /var/lib/apt/lists/*

# 컨테이너 내부와 연결된 포트가 80임을 의미
# 즉 8080:80 이면 8080에서 들어오는게 80으로 컨테이너가 받는다
EXPOSE 80
# apache 서버를 포 그라운드 상태로 유지
CMD ["apache2ctl","-D","FOREGROUND"]
