From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-core: 0.16.0.5 -> 0.16.1.0
Date: Fri, 06 Jul 2018 21:17:48 +0000
Message-ID: <43114.c403149237@nixpkgs.nixlore.dev>
In-Reply-To: <43114@nixpkgs.nixlore.dev>
References: <43114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43114#issuecomment-403149237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43114&attempt_id=690fe5ad-cce7-4331-ab68-656e1011a1f1)

Attempted: altcoins.particl-core

Partial log (click to expand)
```
 /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/mkdir -p '/nix/store/mfigblqh2cxknkcrqzz90q1sfq6gdxmx-particl-core-0.16.1.0/lib/pkgconfig'
 /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c -m 644 libparticlconsensus.pc '/nix/store/mfigblqh2cxknkcrqzz90q1sfq6gdxmx-particl-core-0.16.1.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-particl-core-0.16.1.0.drv-0/particl-core-0.16.1.0'
make[1]: Leaving directory '/private/tmp/nix-build-particl-core-0.16.1.0.drv-0/particl-core-0.16.1.0'
post-installation fixup
gzipping man pages under /nix/store/mfigblqh2cxknkcrqzz90q1sfq6gdxmx-particl-core-0.16.1.0/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mfigblqh2cxknkcrqzz90q1sfq6gdxmx-particl-core-0.16.1.0/lib  /nix/store/mfigblqh2cxknkcrqzz90q1sfq6gdxmx-particl-core-0.16.1.0/bin
patching script interpreter paths in /nix/store/mfigblqh2cxknkcrqzz90q1sfq6gdxmx-particl-core-0.16.1.0
/nix/store/mfigblqh2cxknkcrqzz90q1sfq6gdxmx-particl-core-0.16.1.0
```
