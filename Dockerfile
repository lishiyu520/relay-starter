FROM teddysun/xray:26.9.30

COPY start.sh /start.sh
RUN chmod +x /start.sh

CMD ["/start.sh"]
