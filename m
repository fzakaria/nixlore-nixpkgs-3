From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awsebcli: 3.12.2 -> 3.12.3
Date: Thu, 22 Feb 2018 07:46:20 +0000
Message-ID: <35315.c367594273@nixpkgs.nixlore.dev>
In-Reply-To: <35315@nixpkgs.nixlore.dev>
References: <35315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35315#issuecomment-367594273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35315&attempt_id=d6790436-13c9-4434-bdd6-0f1dfec05154)

Partial log (click to expand)
```
Requirement already satisfied: docutils>=0.10 in /nix/store/mxrg52ck5vmjvsf3r8rrqr2v20rz5xyq-python2.7-docutils-0.14/lib/python2.7/site-packages (from botocore>=1.0.1->awsebcli==3.12.3)
Installing collected packages: awsebcli
Successfully installed awsebcli-3.12.3
/private/tmp/nix-build-awsebcli-3.12.3.drv-0/awsebcli-3.12.3
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2i59j0bn4r1fv8clqzh7ws04rmaa71px-awsebcli-3.12.3/lib  /nix/store/2i59j0bn4r1fv8clqzh7ws04rmaa71px-awsebcli-3.12.3/bin
patching script interpreter paths in /nix/store/2i59j0bn4r1fv8clqzh7ws04rmaa71px-awsebcli-3.12.3
wrapping `/nix/store/2i59j0bn4r1fv8clqzh7ws04rmaa71px-awsebcli-3.12.3/bin/eb'...
wrapping `/nix/store/2i59j0bn4r1fv8clqzh7ws04rmaa71px-awsebcli-3.12.3/bin/ebp'...
```
