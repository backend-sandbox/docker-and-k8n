FROM node  

WORKDIR /app

COPY . /app

RUN npm install

# * RUN node server.js - similar to CMD below, but this would execute during the build process, not at runtime.

# * EXPOSE 80 in the Dockerfile in the end is optional
# It documents that a process in the container will expose this port
# But you still need to then actually expose the port with -p when running docker `run`.
#
# ```shell
# docker run -p 3000:80 <image_name>
# ```
#
# ! Still, it is a best practice to also add EXPOSE in the Dockerfile to document this behavior
EXPOSE 80

CMD ["node", "server.js"]