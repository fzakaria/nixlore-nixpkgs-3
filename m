From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: include docker-credential-gcloud script
Date: Fri, 17 Aug 2018 19:58:55 +0000
Message-ID: <44886.c413973172@nixpkgs.nixlore.dev>
In-Reply-To: <44886@nixpkgs.nixlore.dev>
References: <44886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44886#issuecomment-413973172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44886&attempt_id=c4e788e4-7345-4efb-91cf-cf59497888b9)

Attempted: google-cloud-sdk

Partial log (click to expand)
```
/nix/store/yn9d9rqb71d9khwmrq25ldcli6hhyh8s-google-cloud-sdk-206.0.0/google-cloud-sdk/platform/gsutil/gsutil: interpreter directive changed from "/usr/bin/env python" to "/nix/store/f01rhaxdfip9c49k4mhfjgfrwl5lcamn-python-2.7.15/bin/python"
/nix/store/yn9d9rqb71d9khwmrq25ldcli6hhyh8s-google-cloud-sdk-206.0.0/google-cloud-sdk/platform/gsutil/third_party/apitools/samples/storage_sample/generate_clients.sh: interpreter directive changed from "/bin/bash" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/bash"
/nix/store/yn9d9rqb71d9khwmrq25ldcli6hhyh8s-google-cloud-sdk-206.0.0/google-cloud-sdk/platform/gsutil/third_party/oauth2client/scripts/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/bash"
/nix/store/yn9d9rqb71d9khwmrq25ldcli6hhyh8s-google-cloud-sdk-206.0.0/google-cloud-sdk/platform/gsutil/third_party/oauth2client/scripts/build_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/bash"
/nix/store/yn9d9rqb71d9khwmrq25ldcli6hhyh8s-google-cloud-sdk-206.0.0/google-cloud-sdk/platform/gsutil/third_party/oauth2client/scripts/run_system_tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/bash"
/nix/store/yn9d9rqb71d9khwmrq25ldcli6hhyh8s-google-cloud-sdk-206.0.0/google-cloud-sdk/platform/gsutil/third_party/oauth2client/scripts/install.sh: interpreter directive changed from "/bin/bash" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/bash"
/nix/store/yn9d9rqb71d9khwmrq25ldcli6hhyh8s-google-cloud-sdk-206.0.0/google-cloud-sdk/platform/gsutil/third_party/rsa/speed.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/bash -e"
/nix/store/yn9d9rqb71d9khwmrq25ldcli6hhyh8s-google-cloud-sdk-206.0.0/google-cloud-sdk/platform/bq/bq.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/f01rhaxdfip9c49k4mhfjgfrwl5lcamn-python-2.7.15/bin/python"
checking for references to /build in /nix/store/yn9d9rqb71d9khwmrq25ldcli6hhyh8s-google-cloud-sdk-206.0.0...
/nix/store/yn9d9rqb71d9khwmrq25ldcli6hhyh8s-google-cloud-sdk-206.0.0
```
