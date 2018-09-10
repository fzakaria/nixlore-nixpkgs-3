From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.29.2 -> 1.29.3
Date: Mon, 10 Sep 2018 02:19:26 +0000
Message-ID: <46458.c419768543@nixpkgs.nixlore.dev>
In-Reply-To: <46458@nixpkgs.nixlore.dev>
References: <46458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46458#issuecomment-419768543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46458&attempt_id=3ebf0393-788f-430b-b302-a04434fc701a)

Attempted: busybox

Partial log (click to expand)
```
--------------------------------------------------

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3
shrinking /nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/busybox
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin  /nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin
patching script interpreter paths in /nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3
checking for references to /build in /nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3...
moving /nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/* to /nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin
```
