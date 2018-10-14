From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdp: 1.0.14 -> 1.0.15
Date: Sun, 14 Oct 2018 12:56:18 +0000
Message-ID: <48399.c429624270@nixpkgs.nixlore.dev>
In-Reply-To: <48399@nixpkgs.nixlore.dev>
References: <48399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48399#issuecomment-429624270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48399&attempt_id=f216def5-5ab8-43a1-a965-cbceb7745007)

Attempted: mdp

Partial log (click to expand)
```
install -d /nix/store/qd1gbmkqy165y86b3wfkzkrd67lkwnxa-mdp-1.0.15/bin
install -m 755 mdp /nix/store/qd1gbmkqy165y86b3wfkzkrd67lkwnxa-mdp-1.0.15/bin/mdp
install -d /nix/store/qd1gbmkqy165y86b3wfkzkrd67lkwnxa-mdp-1.0.15/share/man/man1
install -m 644 mdp.1 /nix/store/qd1gbmkqy165y86b3wfkzkrd67lkwnxa-mdp-1.0.15/share/man/man1/mdp.1
post-installation fixup
gzipping man pages under /nix/store/qd1gbmkqy165y86b3wfkzkrd67lkwnxa-mdp-1.0.15/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qd1gbmkqy165y86b3wfkzkrd67lkwnxa-mdp-1.0.15/bin
patching script interpreter paths in /nix/store/qd1gbmkqy165y86b3wfkzkrd67lkwnxa-mdp-1.0.15
/nix/store/qd1gbmkqy165y86b3wfkzkrd67lkwnxa-mdp-1.0.15
```
