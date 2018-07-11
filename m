From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.2 -> 2.3.2.1
Date: Wed, 11 Jul 2018 13:16:00 +0000
Message-ID: <43351.c404164749@nixpkgs.nixlore.dev>
In-Reply-To: <43351@nixpkgs.nixlore.dev>
References: <43351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43351#issuecomment-404164749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43351&attempt_id=69b34701-3b99-4eb7-8499-3f947b482ab1)

Attempted: dovecot

Partial log (click to expand)
```
shrinking /nix/store/xy0wkg563qbwf9j473giihhyx81b46z1-dovecot-2.3.2.1/lib/dovecot/lib20_expire_plugin.so
shrinking /nix/store/xy0wkg563qbwf9j473giihhyx81b46z1-dovecot-2.3.2.1/sbin/dovecot
gzipping man pages under /nix/store/xy0wkg563qbwf9j473giihhyx81b46z1-dovecot-2.3.2.1/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xy0wkg563qbwf9j473giihhyx81b46z1-dovecot-2.3.2.1/lib  /nix/store/xy0wkg563qbwf9j473giihhyx81b46z1-dovecot-2.3.2.1/libexec  /nix/store/xy0wkg563qbwf9j473giihhyx81b46z1-dovecot-2.3.2.1/bin  /nix/store/xy0wkg563qbwf9j473giihhyx81b46z1-dovecot-2.3.2.1/sbin
patching script interpreter paths in /nix/store/xy0wkg563qbwf9j473giihhyx81b46z1-dovecot-2.3.2.1
/nix/store/xy0wkg563qbwf9j473giihhyx81b46z1-dovecot-2.3.2.1/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xy0wkg563qbwf9j473giihhyx81b46z1-dovecot-2.3.2.1...
moving /nix/store/xy0wkg563qbwf9j473giihhyx81b46z1-dovecot-2.3.2.1/sbin/* to /nix/store/xy0wkg563qbwf9j473giihhyx81b46z1-dovecot-2.3.2.1/bin
/nix/store/xy0wkg563qbwf9j473giihhyx81b46z1-dovecot-2.3.2.1
```
