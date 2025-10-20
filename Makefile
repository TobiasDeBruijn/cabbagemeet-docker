make: build

.PHONY: build
build: cabbagemeet
	docker build -t registry.mrfriendly.uk/cabbagemeet:latest cabbagemeet/

.PHONY: upload
upload: build
	docker push registry.mrfriendly.uk/cabbagemeet:latest

cabbagemeet:
	git clone https://github.com/maxerenberg/cabbagemeet.git cabbagemeet/