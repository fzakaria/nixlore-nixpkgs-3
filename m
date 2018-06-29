From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.0 -> 5.2.1
Date: Fri, 29 Jun 2018 11:56:44 +0000
Message-ID: <42763.c401332685@nixpkgs.nixlore.dev>
In-Reply-To: <42763@nixpkgs.nixlore.dev>
References: <42763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42763#issuecomment-401332685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42763&attempt_id=7923499e-88b0-49eb-a482-0127edb94a8e)

Attempted: grafana

Partial log (click to expand)
```
/nix/store/21d3bqhvfcvjxhw9kip6fg0z4fk3h5di-grafana-5.2.1/share/go/src/github.com/grafana/grafana/scripts/build/deploy.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/21d3bqhvfcvjxhw9kip6fg0z4fk3h5di-grafana-5.2.1/share/go/src/github.com/grafana/grafana/scripts/build/download-phantomjs.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash -e"
/nix/store/21d3bqhvfcvjxhw9kip6fg0z4fk3h5di-grafana-5.2.1/share/go/src/github.com/grafana/grafana/scripts/build/sign_packages.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/21d3bqhvfcvjxhw9kip6fg0z4fk3h5di-grafana-5.2.1/share/go/src/github.com/grafana/grafana/scripts/circle-test-backend.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/21d3bqhvfcvjxhw9kip6fg0z4fk3h5di-grafana-5.2.1/share/go/src/github.com/grafana/grafana/scripts/circle-test-frontend.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/21d3bqhvfcvjxhw9kip6fg0z4fk3h5di-grafana-5.2.1/share/go/src/github.com/grafana/grafana/scripts/import_many_dashboards.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/21d3bqhvfcvjxhw9kip6fg0z4fk3h5di-grafana-5.2.1/share/go/src/github.com/grafana/grafana/scripts/trigger_grafana_packer.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/21d3bqhvfcvjxhw9kip6fg0z4fk3h5di-grafana-5.2.1/share/go/src/github.com/grafana/grafana/scripts/trigger_windows_build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/21d3bqhvfcvjxhw9kip6fg0z4fk3h5di-grafana-5.2.1...
/nix/store/bgdy82c1vn0azagn6mihkrj5b150nxy7-grafana-5.2.1-bin
```
