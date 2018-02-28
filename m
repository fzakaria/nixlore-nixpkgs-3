From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanbd: 1.4.4 -> 1.5.1
Date: Wed, 28 Feb 2018 17:37:31 +0000
Message-ID: <36013.c369319113@nixpkgs.nixlore.dev>
In-Reply-To: <36013@nixpkgs.nixlore.dev>
References: <36013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36013#issuecomment-369319113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36013&attempt_id=b647ccc5-55e2-4043-86a3-b1ae14aabd0c)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/lh14gfrr0s6mcr3ljp9pricqd5kd3pfg-scanbd-1.5.1/sbin
patching script interpreter paths in /nix/store/lh14gfrr0s6mcr3ljp9pricqd5kd3pfg-scanbd-1.5.1
/nix/store/lh14gfrr0s6mcr3ljp9pricqd5kd3pfg-scanbd-1.5.1/etc/scanbd/insert.script: interpreter directive changed from " /bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lh14gfrr0s6mcr3ljp9pricqd5kd3pfg-scanbd-1.5.1/etc/scanbd/action.script: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lh14gfrr0s6mcr3ljp9pricqd5kd3pfg-scanbd-1.5.1/etc/scanbd/test.script: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lh14gfrr0s6mcr3ljp9pricqd5kd3pfg-scanbd-1.5.1/etc/scanbd/scanadf.script: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lh14gfrr0s6mcr3ljp9pricqd5kd3pfg-scanbd-1.5.1/etc/scanbd/example.script: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/lh14gfrr0s6mcr3ljp9pricqd5kd3pfg-scanbd-1.5.1...
moving /nix/store/lh14gfrr0s6mcr3ljp9pricqd5kd3pfg-scanbd-1.5.1/sbin/* to /nix/store/lh14gfrr0s6mcr3ljp9pricqd5kd3pfg-scanbd-1.5.1/bin
/nix/store/lh14gfrr0s6mcr3ljp9pricqd5kd3pfg-scanbd-1.5.1
```
