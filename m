From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kompose: 1.5.0 -> 1.9.0
Date: Tue, 27 Feb 2018 05:17:58 +0000
Message-ID: <35743.c368750604@nixpkgs.nixlore.dev>
In-Reply-To: <35743@nixpkgs.nixlore.dev>
References: <35743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35743#issuecomment-368750604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35743&attempt_id=bc845b0d-78f1-4315-a993-8f0aa9a2238b)

Partial log (click to expand)
```
/nix/store/xzb6ncfpix4bac17ddbb3gjddfhwmzfm-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/check-gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/xzb6ncfpix4bac17ddbb3gjddfhwmzfm-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/check-vendor.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/xzb6ncfpix4bac17ddbb3gjddfhwmzfm-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/generate-bintray-json.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/xzb6ncfpix4bac17ddbb3gjddfhwmzfm-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/release.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/xzb6ncfpix4bac17ddbb3gjddfhwmzfm-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/sync-docs.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/xzb6ncfpix4bac17ddbb3gjddfhwmzfm-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test/cmd/fix_detached_head.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/xzb6ncfpix4bac17ddbb3gjddfhwmzfm-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test/cmd/make-test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/xzb6ncfpix4bac17ddbb3gjddfhwmzfm-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test/cmd/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/xzb6ncfpix4bac17ddbb3gjddfhwmzfm-kompose-1.9.0...
/nix/store/8nb16zn6jwj71c8kqzfgdpwi1x9nmqzm-kompose-1.9.0-bin
```
