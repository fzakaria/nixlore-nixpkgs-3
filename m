From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejabberd: 18.01 -> 18.06
Date: Sun, 29 Jul 2018 19:10:51 +0000
Message-ID: <44158.c408698839@nixpkgs.nixlore.dev>
In-Reply-To: <44158@nixpkgs.nixlore.dev>
References: <44158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44158#issuecomment-408698839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44158&attempt_id=93109c84-8ab4-4be8-bc02-6a27b28fd082)

Attempted: ejabberd

Partial log (click to expand)
```
shrinking /nix/store/cc0y12r1xj9h6p4ys9f9xk4n634kz246-ejabberd-18.06/lib/eimp-1.0.6/priv/bin/.eimp-wrapped
shrinking /nix/store/cc0y12r1xj9h6p4ys9f9xk4n634kz246-ejabberd-18.06/lib/cache_tab-1.0.14/priv/lib/ets_cache.so
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cc0y12r1xj9h6p4ys9f9xk4n634kz246-ejabberd-18.06/lib  /nix/store/cc0y12r1xj9h6p4ys9f9xk4n634kz246-ejabberd-18.06/bin  /nix/store/cc0y12r1xj9h6p4ys9f9xk4n634kz246-ejabberd-18.06/sbin
patching script interpreter paths in /nix/store/cc0y12r1xj9h6p4ys9f9xk4n634kz246-ejabberd-18.06
/nix/store/cc0y12r1xj9h6p4ys9f9xk4n634kz246-ejabberd-18.06/sbin/ejabberdctl: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/cc0y12r1xj9h6p4ys9f9xk4n634kz246-ejabberd-18.06/lib/ejabberd-18.06/priv/bin/captcha.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/cc0y12r1xj9h6p4ys9f9xk4n634kz246-ejabberd-18.06...
moving /nix/store/cc0y12r1xj9h6p4ys9f9xk4n634kz246-ejabberd-18.06/sbin/* to /nix/store/cc0y12r1xj9h6p4ys9f9xk4n634kz246-ejabberd-18.06/bin
/nix/store/cc0y12r1xj9h6p4ys9f9xk4n634kz246-ejabberd-18.06
```
