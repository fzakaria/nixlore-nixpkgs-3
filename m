From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] postfix: 3.2.5 -> 3.2.6
Date: Tue, 22 May 2018 18:34:40 +0000
Message-ID: <40913.c391095891@nixpkgs.nixlore.dev>
In-Reply-To: <40913@nixpkgs.nixlore.dev>
References: <40913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40913#issuecomment-391095891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40913&attempt_id=0b93d422-0827-46e2-a8c8-dad35f6c6278)

Attempted: postfix

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/64y2df5hdga1iyhffg02rwgy68gfps9b-postfix-3.2.6/libexec  /nix/store/64y2df5hdga1iyhffg02rwgy68gfps9b-postfix-3.2.6/bin  /nix/store/64y2df5hdga1iyhffg02rwgy68gfps9b-postfix-3.2.6/sbin
patching script interpreter paths in /nix/store/64y2df5hdga1iyhffg02rwgy68gfps9b-postfix-3.2.6
/nix/store/64y2df5hdga1iyhffg02rwgy68gfps9b-postfix-3.2.6/libexec/postfix/.post-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/64y2df5hdga1iyhffg02rwgy68gfps9b-postfix-3.2.6/libexec/postfix/postmulti-script: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/64y2df5hdga1iyhffg02rwgy68gfps9b-postfix-3.2.6/libexec/postfix/.postfix-script-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/64y2df5hdga1iyhffg02rwgy68gfps9b-postfix-3.2.6/libexec/postfix/postfix-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/64y2df5hdga1iyhffg02rwgy68gfps9b-postfix-3.2.6/libexec/postfix/postfix-tls-script: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/64y2df5hdga1iyhffg02rwgy68gfps9b-postfix-3.2.6...
moving /nix/store/64y2df5hdga1iyhffg02rwgy68gfps9b-postfix-3.2.6/sbin/* to /nix/store/64y2df5hdga1iyhffg02rwgy68gfps9b-postfix-3.2.6/bin
```
