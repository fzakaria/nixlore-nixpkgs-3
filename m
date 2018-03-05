From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 4.3.3 -> 5.0.0
Date: Mon, 05 Mar 2018 23:55:26 +0000
Message-ID: <36362.c370610396@nixpkgs.nixlore.dev>
In-Reply-To: <36362@nixpkgs.nixlore.dev>
References: <36362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36362#issuecomment-370610396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36362&attempt_id=6d01364a-a8b5-4fde-9efa-bfdd7a6335ac)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lzy6rvmpl74wm2y0b6wd6g1xg4r6ql0f-dbeaver-ce-5.0.0
shrinking /nix/store/lzy6rvmpl74wm2y0b6wd6g1xg4r6ql0f-dbeaver-ce-5.0.0/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.551.v20171108-1834/eclipse_1630.so
shrinking /nix/store/lzy6rvmpl74wm2y0b6wd6g1xg4r6ql0f-dbeaver-ce-5.0.0/dbeaver/dbeaver
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lzy6rvmpl74wm2y0b6wd6g1xg4r6ql0f-dbeaver-ce-5.0.0/bin 
patching script interpreter paths in /nix/store/lzy6rvmpl74wm2y0b6wd6g1xg4r6ql0f-dbeaver-ce-5.0.0
checking for references to /tmp/nix-build-dbeaver-ce-5.0.0.drv-0 in /nix/store/lzy6rvmpl74wm2y0b6wd6g1xg4r6ql0f-dbeaver-ce-5.0.0...
/nix/store/lzy6rvmpl74wm2y0b6wd6g1xg4r6ql0f-dbeaver-ce-5.0.0
```
