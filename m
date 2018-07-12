From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphonenumber: init at 8.9.9
Date: Thu, 12 Jul 2018 05:36:38 +0000
Message-ID: <43397.c404394928@nixpkgs.nixlore.dev>
In-Reply-To: <43397@nixpkgs.nixlore.dev>
References: <43397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43397#issuecomment-404394928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43397&attempt_id=da9f843f-f9e7-450c-b232-a50115dc9f58)

Attempted: phonenumber

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d14l5lq677lixc3ha8cm3g1r3dvpgqrx-phonenumber-8.9.9
shrinking /nix/store/d14l5lq677lixc3ha8cm3g1r3dvpgqrx-phonenumber-8.9.9/lib64/libgeocoding.so.8.9
shrinking /nix/store/d14l5lq677lixc3ha8cm3g1r3dvpgqrx-phonenumber-8.9.9/lib64/libphonenumber.so.8.9
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d14l5lq677lixc3ha8cm3g1r3dvpgqrx-phonenumber-8.9.9/lib64
patching script interpreter paths in /nix/store/d14l5lq677lixc3ha8cm3g1r3dvpgqrx-phonenumber-8.9.9
checking for references to /build in /nix/store/d14l5lq677lixc3ha8cm3g1r3dvpgqrx-phonenumber-8.9.9...
moving /nix/store/d14l5lq677lixc3ha8cm3g1r3dvpgqrx-phonenumber-8.9.9/lib64/* to /nix/store/d14l5lq677lixc3ha8cm3g1r3dvpgqrx-phonenumber-8.9.9/lib
/nix/store/d14l5lq677lixc3ha8cm3g1r3dvpgqrx-phonenumber-8.9.9
```
