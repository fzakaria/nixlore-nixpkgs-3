From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.mechanize: 0.3.5 -> 0.3.7
Date: Wed, 24 Oct 2018 09:50:44 +0000
Message-ID: <48980.c432591164@nixpkgs.nixlore.dev>
In-Reply-To: <48980@nixpkgs.nixlore.dev>
References: <48980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48980#issuecomment-432591164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48980&attempt_id=94288de3-8216-4287-8542-fb006dc46ee3)

Attempted: python27Packages.mechanize

Partial log (click to expand)
```
Requirement already satisfied: six>=1.9 in /nix/store/1slrgar3c0a9vx5af24v65lwfj9k3i9d-python2.7-six-1.11.0/lib/python2.7/site-packages (from html5lib>=0.999999999->mechanize==0.3.7) (1.11.0)
Requirement already satisfied: webencodings in /nix/store/rm7r19rpl8xgqx6hq8nw7ls3wmz58kfs-python2.7-webencodings-0.5.1/lib/python2.7/site-packages (from html5lib>=0.999999999->mechanize==0.3.7) (0.5.1)
Installing collected packages: mechanize
Successfully installed mechanize-0.3.7
/private/tmp/nix-build-python2.7-mechanize-0.3.7.drv-0/mechanize-0.3.7
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/58krhh5rdppz56w5kmz38vkvkqys3nhq-python2.7-mechanize-0.3.7/lib
patching script interpreter paths in /nix/store/58krhh5rdppz56w5kmz38vkvkqys3nhq-python2.7-mechanize-0.3.7
/nix/store/58krhh5rdppz56w5kmz38vkvkqys3nhq-python2.7-mechanize-0.3.7
```
