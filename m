From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Tue, 20 Mar 2018 13:59:41 +0000
Message-ID: <36978.c374607791@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-374607791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36978&attempt_id=8b4e006d-904c-4fb1-b264-3b9f88f51553)

Attempted: selinux-python

Partial log (click to expand)
```
/nix/store/5hhzhs1z8dl2h09sm018ygvyg8nn7433-selinux-python-2.7/bin/sepolicy: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python -Es"
/nix/store/5hhzhs1z8dl2h09sm018ygvyg8nn7433-selinux-python-2.7/lib/python3.6/site-packages/seobject.py: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python -Es"
/nix/store/5hhzhs1z8dl2h09sm018ygvyg8nn7433-selinux-python-2.7/sbin/semanage: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python -Es"
checking for references to /tmp/nix-build-selinux-python-2.7.drv-0 in /nix/store/5hhzhs1z8dl2h09sm018ygvyg8nn7433-selinux-python-2.7...
moving /nix/store/5hhzhs1z8dl2h09sm018ygvyg8nn7433-selinux-python-2.7/sbin/* to /nix/store/5hhzhs1z8dl2h09sm018ygvyg8nn7433-selinux-python-2.7/bin
wrapping `/nix/store/5hhzhs1z8dl2h09sm018ygvyg8nn7433-selinux-python-2.7/bin/sepolgen-ifgen'...
wrapping `/nix/store/5hhzhs1z8dl2h09sm018ygvyg8nn7433-selinux-python-2.7/bin/audit2allow'...
wrapping `/nix/store/5hhzhs1z8dl2h09sm018ygvyg8nn7433-selinux-python-2.7/bin/chcat'...
wrapping `/nix/store/5hhzhs1z8dl2h09sm018ygvyg8nn7433-selinux-python-2.7/bin/semanage'...
wrapping `/nix/store/5hhzhs1z8dl2h09sm018ygvyg8nn7433-selinux-python-2.7/bin/sepolicy'...
```
