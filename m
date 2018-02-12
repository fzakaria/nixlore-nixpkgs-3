From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Mon, 12 Feb 2018 18:42:16 +0000
Message-ID: <34167.c365020926@nixpkgs.nixlore.dev>
In-Reply-To: <34167@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#issuecomment-365020926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34167&attempt_id=8385b944-ddef-4f7f-854e-ffff759f75bd)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/bqq6bdjf4d60bzs6f6ap1wskjphwh2k0-screenkey-0.9/bin/screenkey
shrinking RPATHs of ELF executables and libraries in /nix/store/bqq6bdjf4d60bzs6f6ap1wskjphwh2k0-screenkey-0.9
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bqq6bdjf4d60bzs6f6ap1wskjphwh2k0-screenkey-0.9/lib  /nix/store/bqq6bdjf4d60bzs6f6ap1wskjphwh2k0-screenkey-0.9/bin 
patching script interpreter paths in /nix/store/bqq6bdjf4d60bzs6f6ap1wskjphwh2k0-screenkey-0.9
checking for references to /tmp/nix-build-screenkey-0.9.drv-0 in /nix/store/bqq6bdjf4d60bzs6f6ap1wskjphwh2k0-screenkey-0.9...
wrapping `/nix/store/bqq6bdjf4d60bzs6f6ap1wskjphwh2k0-screenkey-0.9/bin/.screenkey-wrapped'...
/nix/store/bqq6bdjf4d60bzs6f6ap1wskjphwh2k0-screenkey-0.9
```
