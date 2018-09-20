From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Thu, 20 Sep 2018 18:02:29 +0000
Message-ID: <47023.c423278326@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-423278326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=d9dc128c-7e9b-4fcf-a7bc-c49a96450553)

Attempted: nethack

Partial log (click to expand)
```
shrinking /nix/store/f0wkvafcs2k6ys0rgnl3n36qyz2lgsxq-nethack-3.6.1/libexec/nethack/makedefs
shrinking /nix/store/f0wkvafcs2k6ys0rgnl3n36qyz2lgsxq-nethack-3.6.1/libexec/nethack/lev_comp
shrinking /nix/store/f0wkvafcs2k6ys0rgnl3n36qyz2lgsxq-nethack-3.6.1/games/lib/nethackdir/nethack
shrinking /nix/store/f0wkvafcs2k6ys0rgnl3n36qyz2lgsxq-nethack-3.6.1/games/lib/nethackdir/recover
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f0wkvafcs2k6ys0rgnl3n36qyz2lgsxq-nethack-3.6.1/libexec  /nix/store/f0wkvafcs2k6ys0rgnl3n36qyz2lgsxq-nethack-3.6.1/bin
patching script interpreter paths in /nix/store/f0wkvafcs2k6ys0rgnl3n36qyz2lgsxq-nethack-3.6.1
/nix/store/f0wkvafcs2k6ys0rgnl3n36qyz2lgsxq-nethack-3.6.1/games/nethack: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/f0wkvafcs2k6ys0rgnl3n36qyz2lgsxq-nethack-3.6.1...
/nix/store/f0wkvafcs2k6ys0rgnl3n36qyz2lgsxq-nethack-3.6.1
```
