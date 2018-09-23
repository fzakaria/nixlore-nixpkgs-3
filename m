From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crystal: 0.26.1 and introduce 0.25.1
Date: Sun, 23 Sep 2018 00:41:07 +0000
Message-ID: <47166.c423783175@nixpkgs.nixlore.dev>
In-Reply-To: <47166@nixpkgs.nixlore.dev>
References: <47166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47166#issuecomment-423783175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47166&attempt_id=5e1535b5-de48-45f1-bf54-57233f2503d2)

Attempted: crystal, shards

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5cnm3knpsd9l4mysvghk5b7yfinxvs07-shards-0.8.1
shrinking /nix/store/5cnm3knpsd9l4mysvghk5b7yfinxvs07-shards-0.8.1/bin/shards
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5cnm3knpsd9l4mysvghk5b7yfinxvs07-shards-0.8.1/bin
patching script interpreter paths in /nix/store/5cnm3knpsd9l4mysvghk5b7yfinxvs07-shards-0.8.1
checking for references to /build in /nix/store/5cnm3knpsd9l4mysvghk5b7yfinxvs07-shards-0.8.1...
/nix/store/4s2hk41s6sl951i7z9m4drwxb33ibzdv-crystal-0.26.1
/nix/store/5cnm3knpsd9l4mysvghk5b7yfinxvs07-shards-0.8.1
```
