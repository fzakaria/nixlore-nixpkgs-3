From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: 2.0.34 -> 2.0.37
Date: Tue, 17 Apr 2018 06:34:12 +0000
Message-ID: <39042.c381863726@nixpkgs.nixlore.dev>
In-Reply-To: <39042@nixpkgs.nixlore.dev>
References: <39042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39042#issuecomment-381863726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39042&attempt_id=f9469085-e5ba-4fed-bb29-f08b6637a95a)

Attempted: munin

Partial log (click to expand)
```
/nix/store/af5ja0gxnyhdhg8qgfnfbvxdf7zl110c-munin-2.0.37/lib/plugins/ejabberd_: interpreter directive changed from "" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/af5ja0gxnyhdhg8qgfnfbvxdf7zl110c-munin-2.0.37/lib/plugins/tcp: interpreter directive changed from "" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/af5ja0gxnyhdhg8qgfnfbvxdf7zl110c-munin-2.0.37/lib/plugins/mysql_innodb: interpreter directive changed from "" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/af5ja0gxnyhdhg8qgfnfbvxdf7zl110c-munin-2.0.37/lib/plugins/qmailqstat: interpreter directive changed from "" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/af5ja0gxnyhdhg8qgfnfbvxdf7zl110c-munin-2.0.37/lib/plugins/snort_pattern_match: interpreter directive changed from "" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/af5ja0gxnyhdhg8qgfnfbvxdf7zl110c-munin-2.0.37/lib/plugins/netstat: interpreter directive changed from "" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/af5ja0gxnyhdhg8qgfnfbvxdf7zl110c-munin-2.0.37...
moving /nix/store/af5ja0gxnyhdhg8qgfnfbvxdf7zl110c-munin-2.0.37/sbin/* to /nix/store/af5ja0gxnyhdhg8qgfnfbvxdf7zl110c-munin-2.0.37/bin
Removing references to /usr/{bin,sbin}/ from munin plugins...
/nix/store/af5ja0gxnyhdhg8qgfnfbvxdf7zl110c-munin-2.0.37
```
