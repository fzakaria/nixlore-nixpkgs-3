From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnu-config: Update, allowing hacks to be removed
Date: Mon, 14 May 2018 17:12:47 +0000
Message-ID: <40505.c388893162@nixpkgs.nixlore.dev>
In-Reply-To: <40505@nixpkgs.nixlore.dev>
References: <40505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40505#issuecomment-388893162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40505&attempt_id=ba799495-9f68-43fc-8287-edfa090fc024)

Attempted: binutils, gnu-config

Partial log (click to expand)
```
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/xmk20j11750c0n3zkc5xa7i4dzd182gr-findutils-4.6.0/libexec  /nix/store/xmk20j11750c0n3zkc5xa7i4dzd182gr-findutils-4.6.0/bin
checking for references to /build in /nix/store/xmk20j11750c0n3zkc5xa7i4dzd182gr-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/0n8nwcvlsi4wlwr3gp399c77gajmjl53-findutils-4.6.0-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/0n8nwcvlsi4wlwr3gp399c77gajmjl53-findutils-4.6.0-info...
building '/nix/store/4wmp12jkg3y9i7jhpakr5asywhwvghr8-stdenv.drv'...
building '/nix/store/vnzkp6kmba1xzqkjwx075jnmz0gavrad-gnu-config-2016-12-31.drv'...
/nix/store/bxzwj8fjyshgjb4c5s8cbkf8caqqrrlf-binutils-wrapper-2.28.1
/nix/store/sjpnf8dlrwf702amhnxjaggchasnskgd-gnu-config-2016-12-31
```
