From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.2 -> 5.1.3
Date: Sun, 15 Jul 2018 23:18:46 +0000
Message-ID: <43591.c405125812@nixpkgs.nixlore.dev>
In-Reply-To: <43591@nixpkgs.nixlore.dev>
References: <43591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43591#issuecomment-405125812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43591&attempt_id=876b8cfc-905a-46d4-82c2-e4c8d3de5015)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r5va48vf9pny8y3201af6dshz019jqn9-dbeaver-ce-5.1.3
shrinking /nix/store/r5va48vf9pny8y3201af6dshz019jqn9-dbeaver-ce-5.1.3/dbeaver/dbeaver
shrinking /nix/store/r5va48vf9pny8y3201af6dshz019jqn9-dbeaver-ce-5.1.3/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.551.v20171108-1834/eclipse_1630.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r5va48vf9pny8y3201af6dshz019jqn9-dbeaver-ce-5.1.3/bin 
patching script interpreter paths in /nix/store/r5va48vf9pny8y3201af6dshz019jqn9-dbeaver-ce-5.1.3
checking for references to /tmp/nix-build-dbeaver-ce-5.1.3.drv-0 in /nix/store/r5va48vf9pny8y3201af6dshz019jqn9-dbeaver-ce-5.1.3...
/nix/store/r5va48vf9pny8y3201af6dshz019jqn9-dbeaver-ce-5.1.3
```
