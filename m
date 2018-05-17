From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duperemove: 0.10 -> 0.11
Date: Thu, 17 May 2018 15:43:36 +0000
Message-ID: <40684.c389912867@nixpkgs.nixlore.dev>
In-Reply-To: <40684@nixpkgs.nixlore.dev>
References: <40684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40684#issuecomment-389912867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40684&attempt_id=6e4ba854-b45e-43db-960a-40760c47ccaa)

Attempted: duperemove

Partial log (click to expand)
```
shrinking /nix/store/qddpl7js6mv84d0i254x7i1ha998iqh2-duperemove-0.11/sbin/btrfs-extent-same
shrinking /nix/store/qddpl7js6mv84d0i254x7i1ha998iqh2-duperemove-0.11/sbin/hashstats
shrinking /nix/store/qddpl7js6mv84d0i254x7i1ha998iqh2-duperemove-0.11/sbin/duperemove
gzipping man pages under /nix/store/qddpl7js6mv84d0i254x7i1ha998iqh2-duperemove-0.11/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qddpl7js6mv84d0i254x7i1ha998iqh2-duperemove-0.11/sbin
patching script interpreter paths in /nix/store/qddpl7js6mv84d0i254x7i1ha998iqh2-duperemove-0.11
checking for references to /build in /nix/store/qddpl7js6mv84d0i254x7i1ha998iqh2-duperemove-0.11...
moving /nix/store/qddpl7js6mv84d0i254x7i1ha998iqh2-duperemove-0.11/sbin/* to /nix/store/qddpl7js6mv84d0i254x7i1ha998iqh2-duperemove-0.11/bin
/nix/store/qddpl7js6mv84d0i254x7i1ha998iqh2-duperemove-0.11
```
