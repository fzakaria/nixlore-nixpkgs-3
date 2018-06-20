From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brial: 1.2.3 -> 1.2.4
Date: Wed, 20 Jun 2018 00:59:59 +0000
Message-ID: <42286.c398591117@nixpkgs.nixlore.dev>
In-Reply-To: <42286@nixpkgs.nixlore.dev>
References: <42286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42286#issuecomment-398591117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42286&attempt_id=5451492d-fb63-4533-b2a3-0bc433924bfd)

Attempted: brial

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lqs8rhzx4yh3ibhdhw44m9draksdx2f0-brial-1.2.4
shrinking /nix/store/lqs8rhzx4yh3ibhdhw44m9draksdx2f0-brial-1.2.4/lib/libbrial_groebner.so.3.0.1
shrinking /nix/store/lqs8rhzx4yh3ibhdhw44m9draksdx2f0-brial-1.2.4/lib/libbrial.so.3.0.1
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lqs8rhzx4yh3ibhdhw44m9draksdx2f0-brial-1.2.4/lib
patching script interpreter paths in /nix/store/lqs8rhzx4yh3ibhdhw44m9draksdx2f0-brial-1.2.4
checking for references to /build in /nix/store/lqs8rhzx4yh3ibhdhw44m9draksdx2f0-brial-1.2.4...
/nix/store/lqs8rhzx4yh3ibhdhw44m9draksdx2f0-brial-1.2.4
```
