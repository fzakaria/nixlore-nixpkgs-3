From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: fix tests on aarch64
Date: Mon, 07 May 2018 21:01:14 +0000
Message-ID: <40143.c387205215@nixpkgs.nixlore.dev>
In-Reply-To: <40143@nixpkgs.nixlore.dev>
References: <40143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40143#issuecomment-387205215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40143&attempt_id=d683801d-b494-409d-8fe5-dde821b87e0d)

Attempted: sit

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a6lkxgwd9lvhl2yf82vl99h0rar128lv-sit-0.3.2
shrinking /nix/store/a6lkxgwd9lvhl2yf82vl99h0rar128lv-sit-0.3.2/bin/sit
shrinking /nix/store/a6lkxgwd9lvhl2yf82vl99h0rar128lv-sit-0.3.2/bin/sit-web
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a6lkxgwd9lvhl2yf82vl99h0rar128lv-sit-0.3.2/bin
patching script interpreter paths in /nix/store/a6lkxgwd9lvhl2yf82vl99h0rar128lv-sit-0.3.2
checking for references to /build in /nix/store/a6lkxgwd9lvhl2yf82vl99h0rar128lv-sit-0.3.2...
/nix/store/a6lkxgwd9lvhl2yf82vl99h0rar128lv-sit-0.3.2
```
