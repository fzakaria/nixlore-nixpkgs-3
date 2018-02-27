From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impressive: 0.11.1 -> 0.12.0
Date: Tue, 27 Feb 2018 03:28:28 +0000
Message-ID: <35716.c368735318@nixpkgs.nixlore.dev>
In-Reply-To: <35716@nixpkgs.nixlore.dev>
References: <35716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35716#issuecomment-368735318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35716&attempt_id=cfa65925-4289-4b3b-b474-dd571ac3605e)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xrdylnbdlswc3xwsidpqc2vklkjbrn5h-impressive-0.12.0
gzipping man pages under /nix/store/xrdylnbdlswc3xwsidpqc2vklkjbrn5h-impressive-0.12.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xrdylnbdlswc3xwsidpqc2vklkjbrn5h-impressive-0.12.0/bin 
patching script interpreter paths in /nix/store/xrdylnbdlswc3xwsidpqc2vklkjbrn5h-impressive-0.12.0
/nix/store/xrdylnbdlswc3xwsidpqc2vklkjbrn5h-impressive-0.12.0/bin/.impressive-wrapped: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/f3gm79kp53gcy46c29p19k4hrrz93xdi-python-2.7.14-env/bin/python2"
checking for references to /tmp/nix-build-impressive-0.12.0.drv-0 in /nix/store/xrdylnbdlswc3xwsidpqc2vklkjbrn5h-impressive-0.12.0...
/nix/store/xrdylnbdlswc3xwsidpqc2vklkjbrn5h-impressive-0.12.0
```
