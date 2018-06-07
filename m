From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ats2: 0.3.9 -> 0.3.11
Date: Thu, 07 Jun 2018 13:13:30 +0000
Message-ID: <41610.c395415462@nixpkgs.nixlore.dev>
In-Reply-To: <41610@nixpkgs.nixlore.dev>
References: <41610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41610#issuecomment-395415462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41610&attempt_id=292cfb83-259d-412a-b88d-bc788a8adeba)

Attempted: ats2

Partial log (click to expand)
```
shrinking /nix/store/9gqd0xr8y53rwa61n0p79q96kqdkr4ad-ats2-0.3.11/lib/ats2-postiats-0.3.11/bin/patscc
shrinking /nix/store/9gqd0xr8y53rwa61n0p79q96kqdkr4ad-ats2-0.3.11/lib/ats2-postiats-0.3.11/bin/myatscc
shrinking /nix/store/9gqd0xr8y53rwa61n0p79q96kqdkr4ad-ats2-0.3.11/lib/ats2-postiats-0.3.11/bin/patsopt
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9gqd0xr8y53rwa61n0p79q96kqdkr4ad-ats2-0.3.11/lib  /nix/store/9gqd0xr8y53rwa61n0p79q96kqdkr4ad-ats2-0.3.11/bin
patching script interpreter paths in /nix/store/9gqd0xr8y53rwa61n0p79q96kqdkr4ad-ats2-0.3.11
/nix/store/9gqd0xr8y53rwa61n0p79q96kqdkr4ad-ats2-0.3.11/bin/patscc: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/9gqd0xr8y53rwa61n0p79q96kqdkr4ad-ats2-0.3.11/bin/myatscc: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/9gqd0xr8y53rwa61n0p79q96kqdkr4ad-ats2-0.3.11/bin/patsopt: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/9gqd0xr8y53rwa61n0p79q96kqdkr4ad-ats2-0.3.11...
```
