From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QmidiNet: 0.5.1 -> 0.5.2
Date: Fri, 10 Aug 2018 00:12:19 +0000
Message-ID: <44708.c411936441@nixpkgs.nixlore.dev>
In-Reply-To: <44708@nixpkgs.nixlore.dev>
References: <44708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44708#issuecomment-411936441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44708&attempt_id=b07ed8a4-6d13-4531-b38b-46a8475d4370)

Attempted: QmidiNet

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/96wysc98z00vik9xypg35snmmxg3vs65-qmidinet-0.5.2
shrinking /nix/store/96wysc98z00vik9xypg35snmmxg3vs65-qmidinet-0.5.2/bin/qmidinet
gzipping man pages under /nix/store/96wysc98z00vik9xypg35snmmxg3vs65-qmidinet-0.5.2/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/96wysc98z00vik9xypg35snmmxg3vs65-qmidinet-0.5.2/bin 
patching script interpreter paths in /nix/store/96wysc98z00vik9xypg35snmmxg3vs65-qmidinet-0.5.2
checking for references to /tmp/nix-build-qmidinet-0.5.2.drv-0 in /nix/store/96wysc98z00vik9xypg35snmmxg3vs65-qmidinet-0.5.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/96wysc98z00vik9xypg35snmmxg3vs65-qmidinet-0.5.2
```
