# Docker Blutter

Build
```
git clone https://github.com/thr0ttlin/dblutter.git
cd dblutter
docker build . -t blutter:latest
```

Run
```
docker run --rm -v $(pwd)/arm64-v8a:/input -v $(pwd)/out:/out blutter:latest /input /out
```