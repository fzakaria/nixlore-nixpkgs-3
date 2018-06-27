From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.1.4 -> 5.2.0, replace hard coded version
Date: Wed, 27 Jun 2018 14:04:07 +0000
Message-ID: <42653.c400683295@nixpkgs.nixlore.dev>
In-Reply-To: <42653@nixpkgs.nixlore.dev>
References: <42653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42653#issuecomment-400683295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42653&attempt_id=f0558c79-3ea7-42e6-9941-76a9c2b4378d)

Attempted: grafana

Partial log (click to expand)
```
/nix/store/5rjy6fqmkj92dwb3lpcyrp0r299zda2v-grafana-5.2.0/share/go/src/github.com/grafana/grafana/scripts/build/deploy.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/5rjy6fqmkj92dwb3lpcyrp0r299zda2v-grafana-5.2.0/share/go/src/github.com/grafana/grafana/scripts/build/download-phantomjs.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash -e"
/nix/store/5rjy6fqmkj92dwb3lpcyrp0r299zda2v-grafana-5.2.0/share/go/src/github.com/grafana/grafana/scripts/build/sign_packages.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/5rjy6fqmkj92dwb3lpcyrp0r299zda2v-grafana-5.2.0/share/go/src/github.com/grafana/grafana/scripts/circle-test-backend.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/5rjy6fqmkj92dwb3lpcyrp0r299zda2v-grafana-5.2.0/share/go/src/github.com/grafana/grafana/scripts/circle-test-frontend.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/5rjy6fqmkj92dwb3lpcyrp0r299zda2v-grafana-5.2.0/share/go/src/github.com/grafana/grafana/scripts/import_many_dashboards.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/5rjy6fqmkj92dwb3lpcyrp0r299zda2v-grafana-5.2.0/share/go/src/github.com/grafana/grafana/scripts/trigger_grafana_packer.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/5rjy6fqmkj92dwb3lpcyrp0r299zda2v-grafana-5.2.0/share/go/src/github.com/grafana/grafana/scripts/trigger_windows_build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/5rjy6fqmkj92dwb3lpcyrp0r299zda2v-grafana-5.2.0...
/nix/store/jisahshspam9147hvplxyajgrs3hv53l-grafana-5.2.0-bin
```
