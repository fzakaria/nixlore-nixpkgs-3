From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.17 -> 4.18
Date: Wed, 28 Feb 2018 02:29:27 +0000
Message-ID: <35926.c369099881@nixpkgs.nixlore.dev>
In-Reply-To: <35926@nixpkgs.nixlore.dev>
References: <35926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35926#issuecomment-369099881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35926&attempt_id=8de23945-ae25-46ac-abbe-5b8f716ed6f8)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/23322yndj5lh6n4pr3maj26irnwklq31-nspr-4.18/lib 
patching script interpreter paths in /nix/store/23322yndj5lh6n4pr3maj26irnwklq31-nspr-4.18
checking for references to /tmp/nix-build-nspr-4.18.drv-0 in /nix/store/23322yndj5lh6n4pr3maj26irnwklq31-nspr-4.18...
shrinking RPATHs of ELF executables and libraries in /nix/store/ysgkjcxkci63mj6smp8s2w72abhzxv4p-nspr-4.18-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ysgkjcxkci63mj6smp8s2w72abhzxv4p-nspr-4.18-dev/lib  /nix/store/ysgkjcxkci63mj6smp8s2w72abhzxv4p-nspr-4.18-dev/bin 
patching script interpreter paths in /nix/store/ysgkjcxkci63mj6smp8s2w72abhzxv4p-nspr-4.18-dev
/nix/store/ysgkjcxkci63mj6smp8s2w72abhzxv4p-nspr-4.18-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-nspr-4.18.drv-0 in /nix/store/ysgkjcxkci63mj6smp8s2w72abhzxv4p-nspr-4.18-dev...
```
