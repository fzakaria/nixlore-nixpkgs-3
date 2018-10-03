From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 4.4.7 -> 4.4.8
Date: Wed, 03 Oct 2018 21:31:29 +0000
Message-ID: <47816.c426810866@nixpkgs.nixlore.dev>
In-Reply-To: <47816@nixpkgs.nixlore.dev>
References: <47816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47816#issuecomment-426810866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47816&attempt_id=f40dd6ef-12f7-4c95-98ea-f0c18cba61df)

Attempted: eid-mw

Partial log (click to expand)
```
shrinking /nix/store/c5wrcl6am00bbwhi1gcd0hald3wwsy9k-eid-mw-4.4.8/libexec/beid-askpin
shrinking /nix/store/c5wrcl6am00bbwhi1gcd0hald3wwsy9k-eid-mw-4.4.8/lib/libeidviewer.so.0.1.0
shrinking /nix/store/c5wrcl6am00bbwhi1gcd0hald3wwsy9k-eid-mw-4.4.8/lib/libbeidpkcs11.so.0.0.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c5wrcl6am00bbwhi1gcd0hald3wwsy9k-eid-mw-4.4.8/lib  /nix/store/c5wrcl6am00bbwhi1gcd0hald3wwsy9k-eid-mw-4.4.8/libexec  /nix/store/c5wrcl6am00bbwhi1gcd0hald3wwsy9k-eid-mw-4.4.8/bin
patching script interpreter paths in /nix/store/c5wrcl6am00bbwhi1gcd0hald3wwsy9k-eid-mw-4.4.8
/nix/store/c5wrcl6am00bbwhi1gcd0hald3wwsy9k-eid-mw-4.4.8/bin/eid-nssdb: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/c5wrcl6am00bbwhi1gcd0hald3wwsy9k-eid-mw-4.4.8/bin/beid-update-nssdb: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/c5wrcl6am00bbwhi1gcd0hald3wwsy9k-eid-mw-4.4.8...
/nix/store/c5wrcl6am00bbwhi1gcd0hald3wwsy9k-eid-mw-4.4.8
```
