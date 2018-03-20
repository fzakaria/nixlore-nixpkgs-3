From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.29 -> 2.4.32
Date: Tue, 20 Mar 2018 06:03:35 +0000
Message-ID: <37406.c374486027@nixpkgs.nixlore.dev>
In-Reply-To: <37406@nixpkgs.nixlore.dev>
References: <37406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37406#issuecomment-374486027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37406&attempt_id=3078dc60-52b3-4783-a8db-84c061b3507f)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bxrii50hfkwm170jbklf62p7qmv9iwpv-apache-httpd-2.4.32-man
gzipping man pages under /nix/store/bxrii50hfkwm170jbklf62p7qmv9iwpv-apache-httpd-2.4.32-man/share/man/
strip is /nix/store/5x9nfqa9sxj1dr9z8ln8sy9q6mhkkcqs-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/bxrii50hfkwm170jbklf62p7qmv9iwpv-apache-httpd-2.4.32-man
checking for references to /tmp/nix-build-apache-httpd-2.4.32.drv-0 in /nix/store/bxrii50hfkwm170jbklf62p7qmv9iwpv-apache-httpd-2.4.32-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/4bh641rw531l0js02wk60aw4497cgcb8-apache-httpd-2.4.32-doc
strip is /nix/store/5x9nfqa9sxj1dr9z8ln8sy9q6mhkkcqs-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/4bh641rw531l0js02wk60aw4497cgcb8-apache-httpd-2.4.32-doc
checking for references to /tmp/nix-build-apache-httpd-2.4.32.drv-0 in /nix/store/4bh641rw531l0js02wk60aw4497cgcb8-apache-httpd-2.4.32-doc...
/nix/store/cfy9cyfjwr09nc9cc6hmggpafxs3hqpv-apache-httpd-2.4.32
```
