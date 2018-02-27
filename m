From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herwig: 7.1.1 -> 7.1.2
Date: Tue, 27 Feb 2018 03:10:46 +0000
Message-ID: <35704.c368732414@nixpkgs.nixlore.dev>
In-Reply-To: <35704@nixpkgs.nixlore.dev>
References: <35704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35704#issuecomment-368732414
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35704&attempt_id=47aa9515-c344-4a0f-8ea2-c79d239ac43d)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-herwig-7.1.2.drv-0/Herwig-7.1.2'
make[1]: Leaving directory '/private/tmp/nix-build-herwig-7.1.2.drv-0/Herwig-7.1.2'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rs8yfshb6g3pplf7kcbv1xbjgwlr3vq9-herwig-7.1.2/lib  /nix/store/rs8yfshb6g3pplf7kcbv1xbjgwlr3vq9-herwig-7.1.2/bin
patching script interpreter paths in /nix/store/rs8yfshb6g3pplf7kcbv1xbjgwlr3vq9-herwig-7.1.2
/nix/store/rs8yfshb6g3pplf7kcbv1xbjgwlr3vq9-herwig-7.1.2/bin/herwig-config: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/rs8yfshb6g3pplf7kcbv1xbjgwlr3vq9-herwig-7.1.2
```
