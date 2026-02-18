# Node-RED Dockerfile for Cloud Deployment
# Smart Agriculture IoT Monitoring System
# Student: Ayesha Akhter (12284538)

FROM nodered/node-red:latest

# Set working directory
WORKDIR /data

# Copy the flow configuration
COPY flow_export_Ayesha_Akhter.json /data/flows.json

# Copy package.json for any additional dependencies
COPY package.json /data/package.json

# Install additional Node-RED packages
RUN npm install --production

# Expose Node-RED port
EXPOSE 1880

# Set environment variables
ENV NODE_RED_ENABLE_SAFE_MODE=false
ENV NODE_RED_ENABLE_PROJECTS=false

# Start Node-RED
CMD ["npm", "start", "--", "--userDir", "/data"]
