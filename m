From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.3 -> 1.8.0
Date: Thu, 20 Sep 2018 06:53:02 +0000
Message-ID: <46938.c423061826@nixpkgs.nixlore.dev>
In-Reply-To: <46938@nixpkgs.nixlore.dev>
References: <46938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46938#issuecomment-423061826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46938&attempt_id=fb2dc39c-255f-4045-a70f-934db3cff7da)

Attempted: unbound

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/bn6wjmks472fk504smhsx1fdpawmf9wd-unbound-1.8.0/lib  /nix/store/bn6wjmks472fk504smhsx1fdpawmf9wd-unbound-1.8.0/bin
patching script interpreter paths in /nix/store/bn6wjmks472fk504smhsx1fdpawmf9wd-unbound-1.8.0
/nix/store/bn6wjmks472fk504smhsx1fdpawmf9wd-unbound-1.8.0/bin/unbound-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yiaagi7rganmxnl21k5hrllayy9ddw73-unbound-1.8.0-lib/lib
patching script interpreter paths in /nix/store/yiaagi7rganmxnl21k5hrllayy9ddw73-unbound-1.8.0-lib
gzipping man pages under /nix/store/a7kk98kal89pifi5zdgrrcq6rasfm5bg-unbound-1.8.0-man/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/a7kk98kal89pifi5zdgrrcq6rasfm5bg-unbound-1.8.0-man
/nix/store/bn6wjmks472fk504smhsx1fdpawmf9wd-unbound-1.8.0
```
