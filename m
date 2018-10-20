From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.0.0-rc2 -> 2.0.0-rc3
Date: Sat, 20 Oct 2018 15:08:22 +0000
Message-ID: <48751.c431589631@nixpkgs.nixlore.dev>
In-Reply-To: <48751@nixpkgs.nixlore.dev>
References: <48751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48751#issuecomment-431589631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48751&attempt_id=ff76c825-bd2e-4b0e-8083-a5afab4e6872)

Attempted: freerdp

Partial log (click to expand)
```
shrinking /nix/store/wx1g5dws1inj5kr4y257n9s5yb4bg6zn-freerdp-2.0.0-rc3/lib/libuwac0.so.0.0.1
shrinking /nix/store/wx1g5dws1inj5kr4y257n9s5yb4bg6zn-freerdp-2.0.0-rc3/lib/libwinpr-tools2.so.2.0.0
shrinking /nix/store/wx1g5dws1inj5kr4y257n9s5yb4bg6zn-freerdp-2.0.0-rc3/lib/libfreerdp-shadow2.so.2.0.0
shrinking /nix/store/wx1g5dws1inj5kr4y257n9s5yb4bg6zn-freerdp-2.0.0-rc3/lib/libfreerdp-shadow-subsystem2.so.2.0.0
shrinking /nix/store/wx1g5dws1inj5kr4y257n9s5yb4bg6zn-freerdp-2.0.0-rc3/lib/libfreerdp-client2.so.2.0.0
gzipping man pages under /nix/store/wx1g5dws1inj5kr4y257n9s5yb4bg6zn-freerdp-2.0.0-rc3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wx1g5dws1inj5kr4y257n9s5yb4bg6zn-freerdp-2.0.0-rc3/lib  /nix/store/wx1g5dws1inj5kr4y257n9s5yb4bg6zn-freerdp-2.0.0-rc3/bin
patching script interpreter paths in /nix/store/wx1g5dws1inj5kr4y257n9s5yb4bg6zn-freerdp-2.0.0-rc3
checking for references to /build in /nix/store/wx1g5dws1inj5kr4y257n9s5yb4bg6zn-freerdp-2.0.0-rc3...
```
