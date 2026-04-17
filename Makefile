build_local:
	docker build -t api .

run_local:
	docker run -p 8080:8000 api

build_prod:
	docker build \--platform linux/amd64 \-t ${GCP_REGION}-docker.pkg.dev/${GCP_PROJECT}/${ARTIFACTSREPO}/${IMAGE}:prod \.

push_prod:
	docker push ${GCP_REGION}-docker.pkg.dev/${GCP_PROJECT}/${ARTIFACTSREPO}/${IMAGE}:prod

deploy_cloud_run:
	gcloud run deploy \--image ${GCP_REGION}-docker.pkg.dev/${GCP_PROJECT}/${ARTIFACTSREPO}/${IMAGE}:prod \--region ${GCP_REGION}

make_all: build_prod push_prod deploy_cloud_run
