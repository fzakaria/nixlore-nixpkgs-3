From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diod: 1.0.23 -> 1.0.24
Date: Mon, 26 Feb 2018 05:31:35 +0000
Message-ID: <35619.c368394504@nixpkgs.nixlore.dev>
In-Reply-To: <35619@nixpkgs.nixlore.dev>
References: <35619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35619#issuecomment-368394504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35619&attempt_id=f1ec69f5-8bc8-4344-9def-a22c9d7cac7f)

Partial log (click to expand)
```
shrinking /nix/store/8yry9jwasqmx25iwfv7krwdifvgd241p-diod-1.0.24/sbin/diodmount
shrinking /nix/store/8yry9jwasqmx25iwfv7krwdifvgd241p-diod-1.0.24/sbin/diod
gzipping man pages under /nix/store/8yry9jwasqmx25iwfv7krwdifvgd241p-diod-1.0.24/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8yry9jwasqmx25iwfv7krwdifvgd241p-diod-1.0.24/sbin
patching script interpreter paths in /nix/store/8yry9jwasqmx25iwfv7krwdifvgd241p-diod-1.0.24
/nix/store/8yry9jwasqmx25iwfv7krwdifvgd241p-diod-1.0.24/etc/auto.diod: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/8yry9jwasqmx25iwfv7krwdifvgd241p-diod-1.0.24...
moving /nix/store/8yry9jwasqmx25iwfv7krwdifvgd241p-diod-1.0.24/sbin/* to /nix/store/8yry9jwasqmx25iwfv7krwdifvgd241p-diod-1.0.24/bin
/nix/store/8yry9jwasqmx25iwfv7krwdifvgd241p-diod-1.0.24
```
