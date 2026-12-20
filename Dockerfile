FROM teddysun/xray:26.11.9

COPY start.sh /start.sh
RUN chmod +x /start.sh

CMD ["/start.sh"]
