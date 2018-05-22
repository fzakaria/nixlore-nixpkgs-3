From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.3.0 -> 3.3.1
Date: Tue, 22 May 2018 10:07:33 +0000
Message-ID: <40912.c390936674@nixpkgs.nixlore.dev>
In-Reply-To: <40912@nixpkgs.nixlore.dev>
References: <40912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40912#issuecomment-390936674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40912&attempt_id=0db9300b-9378-483c-ab70-ef98e1645227)

Attempted: postfix

Partial log (click to expand)
```
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dqrkshn6vsvg919bp9j05d8bdj25zyxy-postfix-3.3.1/libexec  /nix/store/dqrkshn6vsvg919bp9j05d8bdj25zyxy-postfix-3.3.1/bin  /nix/store/dqrkshn6vsvg919bp9j05d8bdj25zyxy-postfix-3.3.1/sbin
patching script interpreter paths in /nix/store/dqrkshn6vsvg919bp9j05d8bdj25zyxy-postfix-3.3.1
/nix/store/dqrkshn6vsvg919bp9j05d8bdj25zyxy-postfix-3.3.1/libexec/postfix/.postfix-script-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/dqrkshn6vsvg919bp9j05d8bdj25zyxy-postfix-3.3.1/libexec/postfix/.post-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/dqrkshn6vsvg919bp9j05d8bdj25zyxy-postfix-3.3.1/libexec/postfix/postmulti-script: interpreter directive changed from " /bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/dqrkshn6vsvg919bp9j05d8bdj25zyxy-postfix-3.3.1/libexec/postfix/postfix-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/dqrkshn6vsvg919bp9j05d8bdj25zyxy-postfix-3.3.1/libexec/postfix/postfix-tls-script: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/dqrkshn6vsvg919bp9j05d8bdj25zyxy-postfix-3.3.1...
moving /nix/store/dqrkshn6vsvg919bp9j05d8bdj25zyxy-postfix-3.3.1/sbin/* to /nix/store/dqrkshn6vsvg919bp9j05d8bdj25zyxy-postfix-3.3.1/bin
```
