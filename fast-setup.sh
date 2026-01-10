#!/bin/bash

name=$1
route=$2

project_path="$route/$name"

cleanup(){
echo "ERROR DETECTED"
echo "Reversing files $project_path..."

if [ -d "$project_path" ]; then
rm -rf "$project_path"
fi

exit 1
}

trap cleanup ERR

if [ -z "$1" ] || [ -z "$2" ]; then
echo "WRONG INPUT FORMAT: ./script.sh [name] [path]"
exit 1
fi

echo "Starting server $name setup..."

mkdir -p "$project_path" && cd "$project_path" || exit 1

echo "Creating files and installing dependecies..."
npm init -y
npm install express pg bcrypt dotenv

touch .env server.js

echo "Dependencies successfully installed"
echo "Starting folder setup..."

mkdir -p src/{config,controllers,middlewares,models,routes,services,utils}
touch src/app.js

trap - ERR

echo "Setup finished for $name at $project_path"

