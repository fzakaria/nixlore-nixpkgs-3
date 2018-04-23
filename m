From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpgme: 1.10.0 -> 1.11.1
Date: Mon, 23 Apr 2018 21:06:36 +0000
Message-ID: <39369.c383723120@nixpkgs.nixlore.dev>
In-Reply-To: <39369@nixpkgs.nixlore.dev>
References: <39369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39369#issuecomment-383723120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39369&attempt_id=6ba536af-1782-4fa6-9aef-bfd7ba0caacd)

Attempted: gpgme, systemd

Partial log (click to expand)
```
shrinking /nix/store/h6v682r6kfmn9w3skfmvrhv7slf4qp4d-gpgme-1.11.1-dev/bin/gpgme-json
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h6v682r6kfmn9w3skfmvrhv7slf4qp4d-gpgme-1.11.1-dev/lib  /nix/store/h6v682r6kfmn9w3skfmvrhv7slf4qp4d-gpgme-1.11.1-dev/bin
patching script interpreter paths in /nix/store/h6v682r6kfmn9w3skfmvrhv7slf4qp4d-gpgme-1.11.1-dev
/nix/store/h6v682r6kfmn9w3skfmvrhv7slf4qp4d-gpgme-1.11.1-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/h6v682r6kfmn9w3skfmvrhv7slf4qp4d-gpgme-1.11.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/f9d4s6f21rqb6vs19m13s2l4pxa9k86w-gpgme-1.11.1-info
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/f9d4s6f21rqb6vs19m13s2l4pxa9k86w-gpgme-1.11.1-info
checking for references to /build in /nix/store/f9d4s6f21rqb6vs19m13s2l4pxa9k86w-gpgme-1.11.1-info...
```
