From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Tue, 20 Mar 2018 14:00:49 +0000
Message-ID: <36978.c374608189@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-374608189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36978&attempt_id=97b0dd60-ac3a-4a84-ac2b-a89531039afc)

Attempted: selinux-python

Partial log (click to expand)
```
/nix/store/ajh6zd3l1w5vahl3hqhcbckakrrmb3rq-selinux-python-2.7/bin/sepolicy: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/143hazf8s5236kvprxlrgw9fdgzkrg0v-python3-3.6.4/bin/python -Es"
/nix/store/ajh6zd3l1w5vahl3hqhcbckakrrmb3rq-selinux-python-2.7/lib/python3.6/site-packages/seobject.py: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/143hazf8s5236kvprxlrgw9fdgzkrg0v-python3-3.6.4/bin/python -Es"
checking for references to /build in /nix/store/ajh6zd3l1w5vahl3hqhcbckakrrmb3rq-selinux-python-2.7...
moving /nix/store/ajh6zd3l1w5vahl3hqhcbckakrrmb3rq-selinux-python-2.7/sbin/* to /nix/store/ajh6zd3l1w5vahl3hqhcbckakrrmb3rq-selinux-python-2.7/bin
wrapping `/nix/store/ajh6zd3l1w5vahl3hqhcbckakrrmb3rq-selinux-python-2.7/bin/semanage'...
wrapping `/nix/store/ajh6zd3l1w5vahl3hqhcbckakrrmb3rq-selinux-python-2.7/bin/sepolicy'...
wrapping `/nix/store/ajh6zd3l1w5vahl3hqhcbckakrrmb3rq-selinux-python-2.7/bin/audit2allow'...
wrapping `/nix/store/ajh6zd3l1w5vahl3hqhcbckakrrmb3rq-selinux-python-2.7/bin/sepolgen-ifgen'...
wrapping `/nix/store/ajh6zd3l1w5vahl3hqhcbckakrrmb3rq-selinux-python-2.7/bin/chcat'...
/nix/store/ajh6zd3l1w5vahl3hqhcbckakrrmb3rq-selinux-python-2.7
```
