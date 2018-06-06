From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getdns: 1.4.1 -> 1.4.2
Date: Wed, 06 Jun 2018 20:04:38 +0000
Message-ID: <41595.c395195993@nixpkgs.nixlore.dev>
In-Reply-To: <41595@nixpkgs.nixlore.dev>
References: <41595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41595#issuecomment-395195993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41595&attempt_id=ced1d0a3-50fd-4807-9bb8-11191b1156d3)

Attempted: getdns, stubby

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/07lng3yc1xpzhd29q70l8mg8l1wm7740-stubby-0.2.3
shrinking /nix/store/07lng3yc1xpzhd29q70l8mg8l1wm7740-stubby-0.2.3/bin/stubby
gzipping man pages under /nix/store/07lng3yc1xpzhd29q70l8mg8l1wm7740-stubby-0.2.3/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/07lng3yc1xpzhd29q70l8mg8l1wm7740-stubby-0.2.3/bin
patching script interpreter paths in /nix/store/07lng3yc1xpzhd29q70l8mg8l1wm7740-stubby-0.2.3
checking for references to /build in /nix/store/07lng3yc1xpzhd29q70l8mg8l1wm7740-stubby-0.2.3...
/nix/store/5d36nc0b6dr4dykx3yjg6hd639l59mfl-getdns-1.4.2
/nix/store/07lng3yc1xpzhd29q70l8mg8l1wm7740-stubby-0.2.3
```
