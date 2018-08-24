From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davmail: 4.8.0 -> 4.8.6
Date: Fri, 24 Aug 2018 17:03:40 +0000
Message-ID: <45584.c415820536@nixpkgs.nixlore.dev>
In-Reply-To: <45584@nixpkgs.nixlore.dev>
References: <45584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45584#issuecomment-415820536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45584&attempt_id=67e10d39-4094-44a2-9ed3-651bcd8b6250)

Attempted: davmail

Partial log (click to expand)
```
'./lib/stax-api-1.0.1.jar' -> '/nix/store/phl6sxkqpcax9xkgd8rq92jxfs3179mc-davmail-4.8.6/share/davmail/lib/stax-api-1.0.1.jar'
'./lib/stax2-api-3.1.1.jar' -> '/nix/store/phl6sxkqpcax9xkgd8rq92jxfs3179mc-davmail-4.8.6/share/davmail/lib/stax2-api-3.1.1.jar'
'./lib/woodstox-core-asl-4.1.2.jar' -> '/nix/store/phl6sxkqpcax9xkgd8rq92jxfs3179mc-davmail-4.8.6/share/davmail/lib/woodstox-core-asl-4.1.2.jar'
'./lib/xercesImpl-2.8.1.jar' -> '/nix/store/phl6sxkqpcax9xkgd8rq92jxfs3179mc-davmail-4.8.6/share/davmail/lib/xercesImpl-2.8.1.jar'
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/phl6sxkqpcax9xkgd8rq92jxfs3179mc-davmail-4.8.6/bin
patching script interpreter paths in /nix/store/phl6sxkqpcax9xkgd8rq92jxfs3179mc-davmail-4.8.6
/nix/store/phl6sxkqpcax9xkgd8rq92jxfs3179mc-davmail-4.8.6/share/davmail/davmail.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/sh"
/nix/store/phl6sxkqpcax9xkgd8rq92jxfs3179mc-davmail-4.8.6
```
