From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: 3.1 -> 3.2
Date: Fri, 31 Aug 2018 01:40:38 +0000
Message-ID: <45835.c417522452@nixpkgs.nixlore.dev>
In-Reply-To: <45835@nixpkgs.nixlore.dev>
References: <45835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45835#issuecomment-417522452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45835&attempt_id=4a133658-572a-48bb-841d-4d38a19380dc)

Attempted: git-cola

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/xb53a4crsrrf99h8cbbv78x7rn64gq0d-git-cola-3.2/lib  /nix/store/xb53a4crsrrf99h8cbbv78x7rn64gq0d-git-cola-3.2/bin
patching script interpreter paths in /nix/store/xb53a4crsrrf99h8cbbv78x7rn64gq0d-git-cola-3.2
/nix/store/xb53a4crsrrf99h8cbbv78x7rn64gq0d-git-cola-3.2/share/git-cola/bin/git-xbase: interpreter directive changed from "/usr/bin/env python" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python"
/nix/store/xb53a4crsrrf99h8cbbv78x7rn64gq0d-git-cola-3.2/share/git-cola/bin/ssh-askpass: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/xb53a4crsrrf99h8cbbv78x7rn64gq0d-git-cola-3.2/share/git-cola/bin/ssh-askpass-darwin: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xb53a4crsrrf99h8cbbv78x7rn64gq0d-git-cola-3.2...
wrapping `/nix/store/xb53a4crsrrf99h8cbbv78x7rn64gq0d-git-cola-3.2/bin/git-cola'...
wrapping `/nix/store/xb53a4crsrrf99h8cbbv78x7rn64gq0d-git-cola-3.2/bin/git-dag'...
postPatchMkspecs
/nix/store/xb53a4crsrrf99h8cbbv78x7rn64gq0d-git-cola-3.2
```
