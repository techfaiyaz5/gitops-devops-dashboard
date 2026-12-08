# Lightweight Nginx Alpine base image (~40MB)
FROM nginx:1.27-alpine

# Purane default HTML files hatao (ye layer cache ho jayegi)
RUN rm -rf /usr/share/nginx/html/*

# Sirf app folder copy karo — jab code change hoga tab sirf yahi layer rebuild hogi
COPY app/ /usr/share/nginx/html/

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]