From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 1.11.1 -> 1.12.0
Date: Sat, 13 Oct 2018 03:01:56 +0000
Message-ID: <48129.c429505930@nixpkgs.nixlore.dev>
In-Reply-To: <48129@nixpkgs.nixlore.dev>
References: <48129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48129#issuecomment-429505930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48129&attempt_id=4bea2ea4-10ca-4e88-812f-26131ca95276)

Attempted: gpgme

Partial log (click to expand)
```
shrinking /nix/store/ip8aafdw6i6bx0759f6vdbiq0cawj1jf-gpgme-1.12.0-dev/bin/gpgme-tool
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ip8aafdw6i6bx0759f6vdbiq0cawj1jf-gpgme-1.12.0-dev/lib  /nix/store/ip8aafdw6i6bx0759f6vdbiq0cawj1jf-gpgme-1.12.0-dev/bin
patching script interpreter paths in /nix/store/ip8aafdw6i6bx0759f6vdbiq0cawj1jf-gpgme-1.12.0-dev
/nix/store/ip8aafdw6i6bx0759f6vdbiq0cawj1jf-gpgme-1.12.0-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ip8aafdw6i6bx0759f6vdbiq0cawj1jf-gpgme-1.12.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/y3xm7yibq4ikwb6pjvsdjwziasldsxry-gpgme-1.12.0-info
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/y3xm7yibq4ikwb6pjvsdjwziasldsxry-gpgme-1.12.0-info
checking for references to /build in /nix/store/y3xm7yibq4ikwb6pjvsdjwziasldsxry-gpgme-1.12.0-info...
```
