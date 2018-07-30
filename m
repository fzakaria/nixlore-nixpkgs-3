From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xapian: 1.4.5 -> 1.4.7
Date: Mon, 30 Jul 2018 21:04:52 +0000
Message-ID: <42940.c409010047@nixpkgs.nixlore.dev>
In-Reply-To: <42940@nixpkgs.nixlore.dev>
References: <42940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42940#issuecomment-409010047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42940&attempt_id=b15a2d4e-9073-4c50-aa65-50e9d9c1a94d)

Attempted: xapian, notmuch, mu, recoll

Partial log (click to expand)
```
shrinking /nix/store/fl2fm9yr7a720s40hlgy5jlaw1989y6w-notmuch-0.27/lib/libnotmuch.so.5.2.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fl2fm9yr7a720s40hlgy5jlaw1989y6w-notmuch-0.27/lib  /nix/store/fl2fm9yr7a720s40hlgy5jlaw1989y6w-notmuch-0.27/bin
patching script interpreter paths in /nix/store/fl2fm9yr7a720s40hlgy5jlaw1989y6w-notmuch-0.27
/nix/store/fl2fm9yr7a720s40hlgy5jlaw1989y6w-notmuch-0.27/bin/notmuch-emacs-mua: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/fl2fm9yr7a720s40hlgy5jlaw1989y6w-notmuch-0.27...
/nix/store/r68djs38sd1f3cacm9xgzqsx22m362ca-xapian-1.4.7
/nix/store/fl2fm9yr7a720s40hlgy5jlaw1989y6w-notmuch-0.27
/nix/store/x1zdvzrwh8g2bdh0rdrx6gkand4x9rsb-mu-1.0
/nix/store/d4p80alns16l4pyw6xilmhvc5rf6c9w9-recoll-1.23.7
```
