From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpgme: 1.10.0 -> 1.11.1
Date: Mon, 23 Apr 2018 14:35:01 +0000
Message-ID: <39369.c383597612@nixpkgs.nixlore.dev>
In-Reply-To: <39369@nixpkgs.nixlore.dev>
References: <39369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39369#issuecomment-383597612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39369&attempt_id=5781ec4d-1a72-4f05-a7ff-a87720e93263)

Attempted: gpgme, systemd

Partial log (click to expand)
```
shrinking /nix/store/r8jjcxhd8vk0dq0jhzyj2bpg4g7w38hi-gpgme-1.11.1-dev/bin/gpgme-json
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r8jjcxhd8vk0dq0jhzyj2bpg4g7w38hi-gpgme-1.11.1-dev/lib  /nix/store/r8jjcxhd8vk0dq0jhzyj2bpg4g7w38hi-gpgme-1.11.1-dev/bin
patching script interpreter paths in /nix/store/r8jjcxhd8vk0dq0jhzyj2bpg4g7w38hi-gpgme-1.11.1-dev
/nix/store/r8jjcxhd8vk0dq0jhzyj2bpg4g7w38hi-gpgme-1.11.1-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/r8jjcxhd8vk0dq0jhzyj2bpg4g7w38hi-gpgme-1.11.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/2yygkcg5ivvh43ldzl4nw38plqs757g7-gpgme-1.11.1-info
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/2yygkcg5ivvh43ldzl4nw38plqs757g7-gpgme-1.11.1-info
checking for references to /build in /nix/store/2yygkcg5ivvh43ldzl4nw38plqs757g7-gpgme-1.11.1-info...
```
