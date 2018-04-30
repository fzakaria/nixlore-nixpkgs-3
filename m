From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 13.0.1 -> 13.0.2
Date: Mon, 30 Apr 2018 20:00:52 +0000
Message-ID: <39746.c385511596@nixpkgs.nixlore.dev>
In-Reply-To: <39746@nixpkgs.nixlore.dev>
References: <39746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39746#issuecomment-385511596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39746&attempt_id=56932a2c-5cbd-4150-b606-9788b5f03e95)

Attempted: nextcloud

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3w59j9sim88vlz9h9nqqzxafvzxn4xvb-nextcloud-13.0.2
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3w59j9sim88vlz9h9nqqzxafvzxn4xvb-nextcloud-13.0.2/lib
patching script interpreter paths in /nix/store/3w59j9sim88vlz9h9nqqzxafvzxn4xvb-nextcloud-13.0.2
checking for references to /build in /nix/store/3w59j9sim88vlz9h9nqqzxafvzxn4xvb-nextcloud-13.0.2...
/nix/store/3w59j9sim88vlz9h9nqqzxafvzxn4xvb-nextcloud-13.0.2
```
