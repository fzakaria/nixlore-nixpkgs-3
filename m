From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdp: 1.0.13 -> 1.0.14
Date: Thu, 30 Aug 2018 22:04:31 +0000
Message-ID: <45819.c417482100@nixpkgs.nixlore.dev>
In-Reply-To: <45819@nixpkgs.nixlore.dev>
References: <45819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45819#issuecomment-417482100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45819&attempt_id=366c3d2d-8ffd-481a-882f-f0d951a47860)

Attempted: mdp

Partial log (click to expand)
```
install -d /nix/store/gh4jryrdv7ljj78jc4r7djdinmh11ysj-mdp-1.0.14/bin
install -m 755 mdp /nix/store/gh4jryrdv7ljj78jc4r7djdinmh11ysj-mdp-1.0.14/bin/mdp
install -d /nix/store/gh4jryrdv7ljj78jc4r7djdinmh11ysj-mdp-1.0.14/share/man/man1
install -m 644 mdp.1 /nix/store/gh4jryrdv7ljj78jc4r7djdinmh11ysj-mdp-1.0.14/share/man/man1/mdp.1
post-installation fixup
gzipping man pages under /nix/store/gh4jryrdv7ljj78jc4r7djdinmh11ysj-mdp-1.0.14/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gh4jryrdv7ljj78jc4r7djdinmh11ysj-mdp-1.0.14/bin
patching script interpreter paths in /nix/store/gh4jryrdv7ljj78jc4r7djdinmh11ysj-mdp-1.0.14
/nix/store/gh4jryrdv7ljj78jc4r7djdinmh11ysj-mdp-1.0.14
```
