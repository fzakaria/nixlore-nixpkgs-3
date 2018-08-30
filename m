From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enlightenment: 0.22.3 -> 0.22.4
Date: Thu, 30 Aug 2018 17:11:21 +0000
Message-ID: <45788.c417395898@nixpkgs.nixlore.dev>
In-Reply-To: <45788@nixpkgs.nixlore.dev>
References: <45788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45788#issuecomment-417395898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45788&attempt_id=81cf091c-069a-475a-a9fa-ccaa2b26980f)

Attempted: enlightenment.enlightenment

Partial log (click to expand)
```
shrinking /nix/store/lriryr7pazlvnd0knnhib5bqfn8hk898-enlightenment-0.22.4/lib/enlightenment/modules/syscon/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/lriryr7pazlvnd0knnhib5bqfn8hk898-enlightenment-0.22.4/lib/enlightenment/modules/conf/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/lriryr7pazlvnd0knnhib5bqfn8hk898-enlightenment-0.22.4/lib/enlightenment/modules/xkbswitch/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/lriryr7pazlvnd0knnhib5bqfn8hk898-enlightenment-0.22.4/lib/enlightenment/modules/vkbd/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/lriryr7pazlvnd0knnhib5bqfn8hk898-enlightenment-0.22.4/lib/enlightenment/modules/conf_performance/linux-gnu-x86_64-0.22/module.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lriryr7pazlvnd0knnhib5bqfn8hk898-enlightenment-0.22.4/lib  /nix/store/lriryr7pazlvnd0knnhib5bqfn8hk898-enlightenment-0.22.4/bin
patching script interpreter paths in /nix/store/lriryr7pazlvnd0knnhib5bqfn8hk898-enlightenment-0.22.4
/nix/store/lriryr7pazlvnd0knnhib5bqfn8hk898-enlightenment-0.22.4/bin/enlightenment_remote: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lriryr7pazlvnd0knnhib5bqfn8hk898-enlightenment-0.22.4...
```
