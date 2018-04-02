From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.opencflite: fix build
Date: Mon, 02 Apr 2018 22:29:55 +0000
Message-ID: <38329.c378066795@nixpkgs.nixlore.dev>
In-Reply-To: <38329@nixpkgs.nixlore.dev>
References: <38329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38329#issuecomment-378066795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38329&attempt_id=2c092bc1-7db0-498b-8b4d-172c46b98779)

Attempted: darwin.opencflite

Partial log (click to expand)
```
make[1]: Leaving directory '/build/opencflite-476.19.0/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rqd0vwspgik9aiqak2bn1k566wwfzgmd-opencflite-476.19.0
shrinking /nix/store/rqd0vwspgik9aiqak2bn1k566wwfzgmd-opencflite-476.19.0/lib/libCoreFoundation.so.476.0.19
shrinking /nix/store/rqd0vwspgik9aiqak2bn1k566wwfzgmd-opencflite-476.19.0/lib/libCoreFoundation_debug.so.476.0.19
shrinking /nix/store/rqd0vwspgik9aiqak2bn1k566wwfzgmd-opencflite-476.19.0/lib/libCoreFoundation_profile.so.476.0.19
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rqd0vwspgik9aiqak2bn1k566wwfzgmd-opencflite-476.19.0/lib
patching script interpreter paths in /nix/store/rqd0vwspgik9aiqak2bn1k566wwfzgmd-opencflite-476.19.0
checking for references to /build in /nix/store/rqd0vwspgik9aiqak2bn1k566wwfzgmd-opencflite-476.19.0...
```
