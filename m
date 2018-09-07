From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netsurf.buildsystem: 1.6 -> 1.7
Date: Fri, 07 Sep 2018 00:54:12 +0000
Message-ID: <46249.c419286578@nixpkgs.nixlore.dev>
In-Reply-To: <46249@nixpkgs.nixlore.dev>
References: <46249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46249#issuecomment-419286578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46249&attempt_id=fc59f366-8242-4efb-8306-d74a2f8d3c2f)

Attempted: netsurf.buildsystem

Partial log (click to expand)
```
for C in jenkins-build.sh; do \
        cp citools/$C /nix/store/28rl6x7bznrmg98985npsc6kyzz9nffy-netsurf-buildsystem-1.7/share/netsurf-buildsystem/citools/; \
done
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/28rl6x7bznrmg98985npsc6kyzz9nffy-netsurf-buildsystem-1.7
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/28rl6x7bznrmg98985npsc6kyzz9nffy-netsurf-buildsystem-1.7
/nix/store/28rl6x7bznrmg98985npsc6kyzz9nffy-netsurf-buildsystem-1.7/share/netsurf-buildsystem/citools/jenkins-build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/28rl6x7bznrmg98985npsc6kyzz9nffy-netsurf-buildsystem-1.7...
/nix/store/28rl6x7bznrmg98985npsc6kyzz9nffy-netsurf-buildsystem-1.7
```
