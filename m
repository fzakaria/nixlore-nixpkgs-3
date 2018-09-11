From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Tue, 11 Sep 2018 21:28:44 +0000
Message-ID: <46362.c420431843@nixpkgs.nixlore.dev>
In-Reply-To: <46362@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#issuecomment-420431843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46362&attempt_id=bb1b94d9-baba-44fb-8de5-5057f9528d2f)

Attempted: alacritty

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/04d6b7v15l2mg7aq24xsf9xzgjl18rj5-alacritty-unstable-2018-08-05/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/04d6b7v15l2mg7aq24xsf9xzgjl18rj5-alacritty-unstable-2018-08-05/bin
patching script interpreter paths in /nix/store/04d6b7v15l2mg7aq24xsf9xzgjl18rj5-alacritty-unstable-2018-08-05
checking for references to /build in /nix/store/04d6b7v15l2mg7aq24xsf9xzgjl18rj5-alacritty-unstable-2018-08-05...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hgn9kc9kixyfqm4wk5vqv4m842xlqysi-alacritty-unstable-2018-08-05-terminfo
checking for references to /build in /nix/store/hgn9kc9kixyfqm4wk5vqv4m842xlqysi-alacritty-unstable-2018-08-05-terminfo...
/nix/store/04d6b7v15l2mg7aq24xsf9xzgjl18rj5-alacritty-unstable-2018-08-05
```
