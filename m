From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Thu, 12 Apr 2018 06:00:42 +0000
Message-ID: <38822.c380688329@nixpkgs.nixlore.dev>
In-Reply-To: <38822@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#issuecomment-380688329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38822&attempt_id=a7e1f35c-0b57-4e4a-97dc-4bfedf624ae3)

Attempted: cvs, musl

Partial log (click to expand)
```
/nix/store/rkbdlrzx1jk2ag3jylv0qp44hma9hli5-cvs-1.12.13/share/cvs/contrib/sandbox_status: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/rkbdlrzx1jk2ag3jylv0qp44hma9hli5-cvs-1.12.13/share/cvs/contrib/rcs2log: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/rkbdlrzx1jk2ag3jylv0qp44hma9hli5-cvs-1.12.13/share/cvs/contrib/rcs-to-cvs: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/rkbdlrzx1jk2ag3jylv0qp44hma9hli5-cvs-1.12.13/share/cvs/contrib/newcvsroot: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/rkbdlrzx1jk2ag3jylv0qp44hma9hli5-cvs-1.12.13/share/cvs/contrib/debug_check_log: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/rkbdlrzx1jk2ag3jylv0qp44hma9hli5-cvs-1.12.13/share/cvs/contrib/cvs2vendor: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/rkbdlrzx1jk2ag3jylv0qp44hma9hli5-cvs-1.12.13/bin/cvsbug: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/rkbdlrzx1jk2ag3jylv0qp44hma9hli5-cvs-1.12.13...
/nix/store/rkbdlrzx1jk2ag3jylv0qp44hma9hli5-cvs-1.12.13
/nix/store/y3qb2yfi1gky20vmd534hclm70c580yg-musl-1.1.19
```
