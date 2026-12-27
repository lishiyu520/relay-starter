FROM teddysun/xray:26.12.22

COPY start.sh /start.sh
RUN chmod +x /start.sh

CMD ["/start.sh"]
