From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: 2018-08-16 -> 2018-11-01
Date: Sun, 04 Nov 2018 16:48:12 +0000
Message-ID: <49738.c435685520@nixpkgs.nixlore.dev>
In-Reply-To: <49738@nixpkgs.nixlore.dev>
References: <49738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49738#issuecomment-435685520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49738&attempt_id=813cf30f-ed24-4576-8dc0-5f41aa243a8d)

Attempted: bazel-deps

Partial log (click to expand)
```
INFO: 59 processes: 55 processwrapper-sandbox, 4 worker.
INFO: Build completed successfully, 97 total actions
INFO: Build completed successfully, 97 total actions
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4zk33c6x8mq66d57233579khl729f3ab-bazel-deps-2018-11-01/bin
patching script interpreter paths in /nix/store/4zk33c6x8mq66d57233579khl729f3ab-bazel-deps-2018-11-01
/nix/store/4zk33c6x8mq66d57233579khl729f3ab-bazel-deps-2018-11-01/bin/.gen_maven_deps.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/4zk33c6x8mq66d57233579khl729f3ab-bazel-deps-2018-11-01
```
