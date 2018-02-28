From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 1.1.9 -> 2.0.2
Date: Wed, 28 Feb 2018 12:24:24 +0000
Message-ID: <35960.c369223540@nixpkgs.nixlore.dev>
In-Reply-To: <35960@nixpkgs.nixlore.dev>
References: <35960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35960#issuecomment-369223540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35960&attempt_id=4cf15f5f-681a-4297-bff4-3f0c95e9519f)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pgroonga-2.0.2'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2abwwscf7msixndsk884yvii9k1kks8g-pgroonga-2.0.2
shrinking /nix/store/2abwwscf7msixndsk884yvii9k1kks8g-pgroonga-2.0.2/lib/pgroonga.so
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2abwwscf7msixndsk884yvii9k1kks8g-pgroonga-2.0.2/lib  /nix/store/2abwwscf7msixndsk884yvii9k1kks8g-pgroonga-2.0.2/bin
patching script interpreter paths in /nix/store/2abwwscf7msixndsk884yvii9k1kks8g-pgroonga-2.0.2
checking for references to /build in /nix/store/2abwwscf7msixndsk884yvii9k1kks8g-pgroonga-2.0.2...
/nix/store/2abwwscf7msixndsk884yvii9k1kks8g-pgroonga-2.0.2
```
