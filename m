From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.2.5 -> 3.3.0
Date: Fri, 09 Mar 2018 17:35:45 +0000
Message-ID: <36674.c371884802@nixpkgs.nixlore.dev>
In-Reply-To: <36674@nixpkgs.nixlore.dev>
References: <36674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36674#issuecomment-371884802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36674&attempt_id=8df0d7e6-afe5-450f-9ed6-6efc0fdde2d5)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8h882s0l773xiwgwf6flkig4yskagi3b-postfix-3.3.0/libexec  /nix/store/8h882s0l773xiwgwf6flkig4yskagi3b-postfix-3.3.0/bin  /nix/store/8h882s0l773xiwgwf6flkig4yskagi3b-postfix-3.3.0/sbin 
patching script interpreter paths in /nix/store/8h882s0l773xiwgwf6flkig4yskagi3b-postfix-3.3.0
/nix/store/8h882s0l773xiwgwf6flkig4yskagi3b-postfix-3.3.0/libexec/postfix/.post-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/8h882s0l773xiwgwf6flkig4yskagi3b-postfix-3.3.0/libexec/postfix/postmulti-script: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/8h882s0l773xiwgwf6flkig4yskagi3b-postfix-3.3.0/libexec/postfix/.postfix-script-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/8h882s0l773xiwgwf6flkig4yskagi3b-postfix-3.3.0/libexec/postfix/postfix-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/8h882s0l773xiwgwf6flkig4yskagi3b-postfix-3.3.0/libexec/postfix/postfix-tls-script: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-postfix-3.3.0.drv-0 in /nix/store/8h882s0l773xiwgwf6flkig4yskagi3b-postfix-3.3.0...
moving /nix/store/8h882s0l773xiwgwf6flkig4yskagi3b-postfix-3.3.0/sbin/* to /nix/store/8h882s0l773xiwgwf6flkig4yskagi3b-postfix-3.3.0/bin
```
