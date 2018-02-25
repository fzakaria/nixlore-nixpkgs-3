From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: 5.0.25 -> 5.0.35.1
Date: Sun, 25 Feb 2018 11:23:05 +0000
Message-ID: <35534.c368301348@nixpkgs.nixlore.dev>
In-Reply-To: <35534@nixpkgs.nixlore.dev>
References: <35534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35534#issuecomment-368301348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35534&attempt_id=8ca6ae9b-8758-489a-8642-befc6446a74c)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2gm0vzwf7y2fvy78mpz3f7050hwm25bw-zotero-5.0.35.1-pkg/bin 
patching script interpreter paths in /nix/store/2gm0vzwf7y2fvy78mpz3f7050hwm25bw-zotero-5.0.35.1-pkg
/nix/store/2gm0vzwf7y2fvy78mpz3f7050hwm25bw-zotero-5.0.35.1-pkg/data/extensions/zoteroOpenOfficeIntegration@zotero.org/scripts/symlink_sdk: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/2gm0vzwf7y2fvy78mpz3f7050hwm25bw-zotero-5.0.35.1-pkg/data/set_launcher_icon: interpreter directive changed from "/bin/bash -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -e"
/nix/store/2gm0vzwf7y2fvy78mpz3f7050hwm25bw-zotero-5.0.35.1-pkg/data/zotero: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-zotero-5.0.35.1-pkg.drv-0 in /nix/store/2gm0vzwf7y2fvy78mpz3f7050hwm25bw-zotero-5.0.35.1-pkg...
Wrapping program /nix/store/2gm0vzwf7y2fvy78mpz3f7050hwm25bw-zotero-5.0.35.1-pkg/bin/zotero
building path(s) ‘/nix/store/ghaji9d41nad0ysbpjmwd60369arlk1c-zotero-5.0.35.1’
/nix/store/ghaji9d41nad0ysbpjmwd60369arlk1c-zotero-5.0.35.1
```
