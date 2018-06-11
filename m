From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Mon, 11 Jun 2018 10:35:08 +0000
Message-ID: <41723.c396199076@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-396199076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41723&attempt_id=63a02369-f536-46dc-8171-4b57c294f92f)

Attempted: gvfs, udiskie

Partial log (click to expand)
```
/nix/store/56vmvn3wy86jh7zvcgdk4bchj93rm1fy-gvfs-1.36.2/bin/gvfs-rename: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/56vmvn3wy86jh7zvcgdk4bchj93rm1fy-gvfs-1.36.2/bin/gvfs-rm: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/56vmvn3wy86jh7zvcgdk4bchj93rm1fy-gvfs-1.36.2/bin/gvfs-copy: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/56vmvn3wy86jh7zvcgdk4bchj93rm1fy-gvfs-1.36.2/bin/gvfs-move: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/56vmvn3wy86jh7zvcgdk4bchj93rm1fy-gvfs-1.36.2/bin/gvfs-monitor-file: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/56vmvn3wy86jh7zvcgdk4bchj93rm1fy-gvfs-1.36.2/bin/gvfs-monitor-dir: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/56vmvn3wy86jh7zvcgdk4bchj93rm1fy-gvfs-1.36.2/bin/gvfs-mkdir: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/56vmvn3wy86jh7zvcgdk4bchj93rm1fy-gvfs-1.36.2/bin/gvfs-mime: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/56vmvn3wy86jh7zvcgdk4bchj93rm1fy-gvfs-1.36.2/bin/gvfs-less: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/56vmvn3wy86jh7zvcgdk4bchj93rm1fy-gvfs-1.36.2...
```
