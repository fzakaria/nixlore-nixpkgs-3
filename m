From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.11.0 -> 1.11.3
Date: Mon, 06 Aug 2018 23:16:15 +0000
Message-ID: <44509.c410882301@nixpkgs.nixlore.dev>
In-Reply-To: <44509@nixpkgs.nixlore.dev>
References: <44509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44509#issuecomment-410882301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44509&attempt_id=c279436d-923b-4707-875a-175952f71136)

Attempted: libinput

Partial log (click to expand)
```
/nix/store/l26mkxswp4sh5yhzd0rix4nszyrd27gq-libinput-1.11.3/libexec/libinput/libinput-measure-touchpad-pressure: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bgcg17r2v7dbz9a9zp98l9hxy6s4sqad-python3-3.6.6/bin/python3"
/nix/store/l26mkxswp4sh5yhzd0rix4nszyrd27gq-libinput-1.11.3/libexec/libinput/libinput-measure-touchpad-tap: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bgcg17r2v7dbz9a9zp98l9hxy6s4sqad-python3-3.6.6/bin/python3"
/nix/store/l26mkxswp4sh5yhzd0rix4nszyrd27gq-libinput-1.11.3/libexec/libinput/libinput-measure-fuzz: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bgcg17r2v7dbz9a9zp98l9hxy6s4sqad-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/l26mkxswp4sh5yhzd0rix4nszyrd27gq-libinput-1.11.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/rpjxg3yj9vn5fwhanvlvvcf91bfq8wfn-libinput-1.11.3-dev
strip is /nix/store/9j0pcdyfj2lmp9p4532h9n8wzrj1ms8p-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rpjxg3yj9vn5fwhanvlvvcf91bfq8wfn-libinput-1.11.3-dev/lib
patching script interpreter paths in /nix/store/rpjxg3yj9vn5fwhanvlvvcf91bfq8wfn-libinput-1.11.3-dev
checking for references to /build in /nix/store/rpjxg3yj9vn5fwhanvlvvcf91bfq8wfn-libinput-1.11.3-dev...
/nix/store/l26mkxswp4sh5yhzd0rix4nszyrd27gq-libinput-1.11.3
```
