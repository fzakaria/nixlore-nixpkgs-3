From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] python.pkgs.grpcio: use system openssl, zlib, and c-ares
Date: Tue, 28 Apr 2020 01:46:07 +0000
Message-ID: <86154.c620327618@nixpkgs.nixlore.dev>
In-Reply-To: <86154@nixpkgs.nixlore.dev>
References: <86154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86154#issuecomment-620327618
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 86154` [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:
- python27Packages.tensorflow-probability

- python37Packages.tensorflow-build_2

- python38Packages.google_cloud_automl

- python38Packages.google_cloud_bigquery

- python38Packages.google_cloud_container

- python38Packages.google_cloud_datastore

- python38Packages.google_cloud_dns

- python38Packages.google_cloud_error_reporting

- python38Packages.google_cloud_logging

- python38Packages.google_cloud_resource_manager

- python38Packages.google_cloud_runtimeconfig

- python38Packages.google_cloud_spanner

- python38Packages.google_cloud_storage

- python38Packages.google_cloud_translate

- python38Packages.tensorflow-probability

  28 packages failed to build:
- dvc-with-remotes

- python27Packages.tensorflow-bin (python27Packages.tensorflow-bin_1)

- python27Packages.tensorflow-bin_2

- python27Packages.tensorflow-tensorboard_2

- python37Packages.arviz

- python37Packages.google_cloud_automl

- python37Packages.google_cloud_bigquery

- python37Packages.google_cloud_bigtable

- python37Packages.google_cloud_container

- python37Packages.google_cloud_datastore

- python37Packages.google_cloud_dns

- python37Packages.google_cloud_error_reporting

- python37Packages.google_cloud_logging

- python37Packages.google_cloud_resource_manager

- python37Packages.google_cloud_runtimeconfig

- python37Packages.google_cloud_spanner

- python37Packages.google_cloud_storage

- python37Packages.google_cloud_translate

- python37Packages.optuna

- python37Packages.pytorchWithCuda

- python37Packages.rl-coach

- python37Packages.tensorflow-bin

- python37Packages.tensorflow-bin_2

- python37Packages.tensorflowWithCuda

- python38Packages.google_cloud_bigtable

- python38Packages.pytorch (python38Packages.pytorchWithoutCuda)

- python38Packages.pytorchWithCuda

- python38Packages.torchvision

  68 packages built:
- python27Packages.grpc_google_iam_v1

- python27Packages.grpcio

- python27Packages.grpcio-gcp

- python27Packages.grpcio-tools

- python27Packages.tensorflow-tensorboard (python27Packages.tensorflow-tensorboard_1)

- python37Packages.baselines

- python37Packages.dm-sonnet

- python37Packages.edward

- python37Packages.google_api_core

- python37Packages.google_cloud_asset

- python37Packages.google_cloud_bigquery_datatransfer

- python37Packages.google_cloud_core

- python37Packages.google_cloud_dataproc

- python37Packages.google_cloud_dlp

- python37Packages.google_cloud_firestore

- python37Packages.google_cloud_iot

- python37Packages.google_cloud_kms

- python37Packages.google_cloud_language

- python37Packages.google_cloud_monitoring

- python37Packages.google_cloud_pubsub

- python37Packages.google_cloud_redis

- python37Packages.google_cloud_securitycenter

- python37Packages.google_cloud_speech

- python37Packages.google_cloud_tasks

- python37Packages.google_cloud_texttospeech

- python37Packages.google_cloud_trace

- python37Packages.google_cloud_videointelligence

- python37Packages.google_cloud_vision

- python37Packages.google_cloud_websecurityscanner

- python37Packages.graph_nets

- python37Packages.grpc_google_iam_v1

- python37Packages.grpcio

- python37Packages.grpcio-gcp

- python37Packages.grpcio-tools

- python37Packages.pytorch (python37Packages.pytorchWithoutCuda)

- python37Packages.tensorflow (python37Packages.tensorflowWithoutCuda)

- python37Packages.tensorflow-probability

- python37Packages.tensorflow-tensorboard

- python37Packages.tensorflow-tensorboard_2

- python37Packages.tflearn

- python37Packages.torchvision

- python38Packages.google_api_core

- python38Packages.google_cloud_asset

- python38Packages.google_cloud_bigquery_datatransfer

- python38Packages.google_cloud_core

- python38Packages.google_cloud_dataproc

- python38Packages.google_cloud_dlp

- python38Packages.google_cloud_firestore

- python38Packages.google_cloud_iot

- python38Packages.google_cloud_kms

- python38Packages.google_cloud_language

- python38Packages.google_cloud_monitoring

- python38Packages.google_cloud_pubsub

- python38Packages.google_cloud_redis

- python38Packages.google_cloud_securitycenter

- python38Packages.google_cloud_speech

- python38Packages.google_cloud_tasks

- python38Packages.google_cloud_texttospeech

- python38Packages.google_cloud_trace

- python38Packages.google_cloud_videointelligence

- python38Packages.google_cloud_vision

- python38Packages.google_cloud_websecurityscanner

- python38Packages.grpc_google_iam_v1

- python38Packages.grpcio

- python38Packages.grpcio-gcp

- python38Packages.grpcio-tools

- python38Packages.tensorflow-tensorboard

- python38Packages.tensorflow-tensorboard_2
