From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] units: 2.17 -> 2.18
Date: Tue, 23 Oct 2018 08:46:42 +0000
Message-ID: <48863.c432155243@nixpkgs.nixlore.dev>
In-Reply-To: <48863@nixpkgs.nixlore.dev>
References: <48863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48863#issuecomment-432155243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48863&attempt_id=6fde90f8-3c04-440a-bb27-6b899cb5594e)

Attempted: units

Partial log (click to expand)
```
/nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c units /nix/store/9qsaxfxr1kw7n12kfb4h8bmsjy12amp5-units-2.18/bin/`echo units|sed 's,x,x,'`
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9qsaxfxr1kw7n12kfb4h8bmsjy12amp5-units-2.18
shrinking /nix/store/9qsaxfxr1kw7n12kfb4h8bmsjy12amp5-units-2.18/bin/units
gzipping man pages under /nix/store/9qsaxfxr1kw7n12kfb4h8bmsjy12amp5-units-2.18/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9qsaxfxr1kw7n12kfb4h8bmsjy12amp5-units-2.18/bin
patching script interpreter paths in /nix/store/9qsaxfxr1kw7n12kfb4h8bmsjy12amp5-units-2.18
checking for references to /build in /nix/store/9qsaxfxr1kw7n12kfb4h8bmsjy12amp5-units-2.18...
/nix/store/9qsaxfxr1kw7n12kfb4h8bmsjy12amp5-units-2.18
```
