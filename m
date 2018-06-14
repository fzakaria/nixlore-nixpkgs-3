From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.8.2 -> 1.8.3 (for CVE-2018-0495)
Date: Thu, 14 Jun 2018 11:19:07 +0000
Message-ID: <41981.c397260089@nixpkgs.nixlore.dev>
In-Reply-To: <41981@nixpkgs.nixlore.dev>
References: <41981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41981#issuecomment-397260089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41981&attempt_id=8b094ea1-d9de-4a7e-8fa6-3dc030dff62d)

Attempted: libgcrypt

Partial log (click to expand)
```
strip is /nix/store/9izld2rdcq40lvlf6vjvyf2ps9vsn6bp-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y7k667qyn4hvldrmwwbs9bqz48s4mnam-libgcrypt-1.8.3-dev/bin
patching script interpreter paths in /nix/store/y7k667qyn4hvldrmwwbs9bqz48s4mnam-libgcrypt-1.8.3-dev
/nix/store/y7k667qyn4hvldrmwwbs9bqz48s4mnam-libgcrypt-1.8.3-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/4nb88898hifnf1h6ldkr8vl24hry9kmg-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/y7k667qyn4hvldrmwwbs9bqz48s4mnam-libgcrypt-1.8.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/vrq1jwamq8c81xmpl25bhkv55c2bds98-libgcrypt-1.8.3-info
strip is /nix/store/9izld2rdcq40lvlf6vjvyf2ps9vsn6bp-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vrq1jwamq8c81xmpl25bhkv55c2bds98-libgcrypt-1.8.3-info
checking for references to /build in /nix/store/vrq1jwamq8c81xmpl25bhkv55c2bds98-libgcrypt-1.8.3-info...
/nix/store/mda3iazlhqpypb0pzh81mp3gx5f80b42-libgcrypt-1.8.3
```
