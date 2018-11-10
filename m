From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: 6.11.0 -> 6.12.0
Date: Sat, 10 Nov 2018 07:16:36 +0000
Message-ID: <50136.c437564344@nixpkgs.nixlore.dev>
In-Reply-To: <50136@nixpkgs.nixlore.dev>
References: <50136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50136#issuecomment-437564344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50136&attempt_id=4595cd31-068c-4cd9-98d8-41643be78af6)

Attempted: csound

Partial log (click to expand)
```
shrinking /nix/store/h69i9dzfzpmbh595l1nqbj70148i8zzg-csound-6.12.0/lib/csound/plugins64-6.0/libcs_date.so
shrinking /nix/store/h69i9dzfzpmbh595l1nqbj70148i8zzg-csound-6.12.0/lib/csound/plugins64-6.0/libampmidid.so
shrinking /nix/store/h69i9dzfzpmbh595l1nqbj70148i8zzg-csound-6.12.0/lib/csound/plugins64-6.0/libsignalflowgraph.so
shrinking /nix/store/h69i9dzfzpmbh595l1nqbj70148i8zzg-csound-6.12.0/lib/csound/plugins64-6.0/libmixer.so
shrinking /nix/store/h69i9dzfzpmbh595l1nqbj70148i8zzg-csound-6.12.0/lib/libcsound64.so.6.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h69i9dzfzpmbh595l1nqbj70148i8zzg-csound-6.12.0/lib  /nix/store/h69i9dzfzpmbh595l1nqbj70148i8zzg-csound-6.12.0/bin
/nix/store/h69i9dzfzpmbh595l1nqbj70148i8zzg-csound-6.12.0
patching script interpreter paths in /nix/store/h69i9dzfzpmbh595l1nqbj70148i8zzg-csound-6.12.0
checking for references to /build in /nix/store/h69i9dzfzpmbh595l1nqbj70148i8zzg-csound-6.12.0...
```
