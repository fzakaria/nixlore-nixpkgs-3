From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180623 -> 20180707
Date: Wed, 11 Jul 2018 17:51:34 +0000
Message-ID: <43372.c404256125@nixpkgs.nixlore.dev>
In-Reply-To: <43372@nixpkgs.nixlore.dev>
References: <43372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43372#issuecomment-404256125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43372&attempt_id=5ab810e3-f27b-4555-b014-aa5eee0eb2fa)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6skc3i9zhkmsaam72j9sj2pqir727x39-chirp-daily-20180707
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6skc3i9zhkmsaam72j9sj2pqir727x39-chirp-daily-20180707/bin
patching script interpreter paths in /nix/store/6skc3i9zhkmsaam72j9sj2pqir727x39-chirp-daily-20180707
/nix/store/6skc3i9zhkmsaam72j9sj2pqir727x39-chirp-daily-20180707/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python"
/nix/store/6skc3i9zhkmsaam72j9sj2pqir727x39-chirp-daily-20180707/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python"
checking for references to /build in /nix/store/6skc3i9zhkmsaam72j9sj2pqir727x39-chirp-daily-20180707...
/nix/store/6skc3i9zhkmsaam72j9sj2pqir727x39-chirp-daily-20180707
```
