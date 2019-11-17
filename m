From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apt: 1.4.6 -> 1.8.4
Date: Sun, 17 Nov 2019 15:52:57 +0000
Message-ID: <69571.r318028101@nixpkgs.nixlore.dev>
In-Reply-To: <69571@nixpkgs.nixlore.dev>
References: <69571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69571#pullrequestreview-318028101
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 69571` [1](https://github.com/Mic92/nix-review)

  1 package were build:
- apt

---
```console
$ /nix/store/3cjlk16kx0bqxzmi76i1gaipj9fcnmdv-apt-1.8.4/bin/apt --version
apt 1.8.4 (amd64)
E: Unable to determine a suitable packaging system type

$ /nix/store/3cjlk16kx0bqxzmi76i1gaipj9fcnmdv-apt-1.8.4/bin/apt-get --version
apt 1.8.4 (amd64)
Supported modules:
 Ver: Standard .deb
 Pkg:  Debian dpkg interface (Priority 0)
 Pkg:  Debian APT solver interface (Priority -1000)
 Pkg:  Debian APT planner interface (Priority -1000)
 S.L: 'deb' Debian binary tree
 S.L: 'deb-src' Debian source tree
 Idx: Debian Source Index
 Idx: Debian Package Index
 Idx: Debian Translation Index
 Idx: Debian dpkg status file
 Idx: Debian deb file
 Idx: Debian dsc file
 Idx: Debian control file
 Idx: EDSP scenario file
 Idx: EIPP scenario file
E: Unable to determine a suitable packaging system type
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
