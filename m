From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-postfix-exporter: 0.1.1 -> 0.1.2
Date: Fri, 04 May 2018 13:47:53 +0000
Message-ID: <39971.c386606731@nixpkgs.nixlore.dev>
In-Reply-To: <39971@nixpkgs.nixlore.dev>
References: <39971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39971#issuecomment-386606731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39971&attempt_id=58ef65a6-d088-40f1-9d40-70b80e4c22d2)

Attempted: prometheus-postfix-exporter

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3igmvah35jr21a90h4533q1543f5dykh-postfix_exporter-0.1.2-bin/bin
patching script interpreter paths in /nix/store/3igmvah35jr21a90h4533q1543f5dykh-postfix_exporter-0.1.2-bin
checking for references to /build in /nix/store/3igmvah35jr21a90h4533q1543f5dykh-postfix_exporter-0.1.2-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/fgrwqpyw7m24hzl4k99wm9s1kkvsw7w6-postfix_exporter-0.1.2
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fgrwqpyw7m24hzl4k99wm9s1kkvsw7w6-postfix_exporter-0.1.2
/nix/store/fgrwqpyw7m24hzl4k99wm9s1kkvsw7w6-postfix_exporter-0.1.2/share/go/src/github.com/kumina/postfix_exporter/build_static.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/fgrwqpyw7m24hzl4k99wm9s1kkvsw7w6-postfix_exporter-0.1.2...
/nix/store/3igmvah35jr21a90h4533q1543f5dykh-postfix_exporter-0.1.2-bin
```
