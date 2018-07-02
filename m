From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Mon, 02 Jul 2018 20:38:16 +0000
Message-ID: <42308.c401927236@nixpkgs.nixlore.dev>
In-Reply-To: <42308@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#issuecomment-401927236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42308&attempt_id=a0f00c81-cb35-43d0-9cbc-989cc4555e8d)

Attempted: faba-icon-theme, moka-icon-theme, arc-icon-theme, faba-mono-icons

Partial log (click to expand)
```
'./Arc/status/symbolic/weather-storm-symbolic.svg' -> '/nix/store/agkifhp1l5lp59v96i88dg3ap4wp4lsj-arc-icon-theme-2016-11-22/share/icons/./Arc/status/symbolic/weather-storm-symbolic.svg'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/agkifhp1l5lp59v96i88dg3ap4wp4lsj-arc-icon-theme-2016-11-22
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/agkifhp1l5lp59v96i88dg3ap4wp4lsj-arc-icon-theme-2016-11-22
checking for references to /build in /nix/store/agkifhp1l5lp59v96i88dg3ap4wp4lsj-arc-icon-theme-2016-11-22...
gtk-update-icon-cache: Cache file created successfully.
```
