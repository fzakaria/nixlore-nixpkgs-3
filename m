From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inav: init at 2.0.0-rc2; betaflight: 3.2.3 -> 3.4.0-rc4
Date: Mon, 02 Jul 2018 13:16:26 +0000
Message-ID: <40978.c401800617@nixpkgs.nixlore.dev>
In-Reply-To: <40978@nixpkgs.nixlore.dev>
References: <40978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40978#issuecomment-401800617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40978&attempt_id=62b1dc4f-1b78-4303-9d5d-121f4f377320)

Attempted: betaflight, inav

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
Building YUPIF7 succeeded.
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1nprzcirihimv04jv9lwb5ykdvrvbrzr-betaflight-3.4.0-rc4
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1nprzcirihimv04jv9lwb5ykdvrvbrzr-betaflight-3.4.0-rc4
checking for references to /build in /nix/store/1nprzcirihimv04jv9lwb5ykdvrvbrzr-betaflight-3.4.0-rc4...
/nix/store/1nprzcirihimv04jv9lwb5ykdvrvbrzr-betaflight-3.4.0-rc4
/nix/store/ji2y33x0cc4nh5m6p08rgsjj8kswfngy-inav-2.0.0-rc2
```
