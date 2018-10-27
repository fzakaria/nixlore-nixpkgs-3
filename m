From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Sat, 27 Oct 2018 11:13:39 +0000
Message-ID: <45744.c433611654@nixpkgs.nixlore.dev>
In-Reply-To: <45744@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#issuecomment-433611654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45744&attempt_id=a27f7374-1bda-43b8-b28a-4578aa1768f2)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/9iv1bxz4ym5p4j4dwggnjshwsckjlqli-help2man-1.47.7.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0j7jdigv6ryc7z3443zrpbc1ka6007f7-binutils-wrapper-2.30.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/lr5g74780fq3i4bggwpfqngzb6c42jp5-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4mlwdzz2qyjfv196faysg6g21wbki8fz-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i53ihy7zkz7wz19nn3pz2zgchf4hhmnk-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jk25mdhvn82yax1c3dfkh93znxdnblmb-gcc-wrapper-7.3.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/hnxyd538zxnzfpx4qy6mh2b9zcf813xa-hook.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/51in88c04wjajdvl5ikhzfgibygp92pq-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vpmkx8kvddj347n42d8n5nj49z7rkmrq-stdenv-linux.drv': 25 dependencies couldn't be built
error: build of '/nix/store/vpmkx8kvddj347n42d8n5nj49z7rkmrq-stdenv-linux.drv' failed
```
