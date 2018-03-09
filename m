From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soxr: 0.1.2 -> 0.1.3
Date: Fri, 09 Mar 2018 21:26:42 +0000
Message-ID: <36695.c371949683@nixpkgs.nixlore.dev>
In-Reply-To: <36695@nixpkgs.nixlore.dev>
References: <36695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36695#issuecomment-371949683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36695&attempt_id=489dda68-f478-4471-adb3-189a2e70cc49)

Partial log (click to expand)
```
Moving /nix/store/9bz1nl95pixiay8wb6yp62gg1170r9gd-soxr-0.1.3/share/doc to /nix/store/bbbrq0qsfmzrv6d33kv721qj1sxggb95-soxr-0.1.3-doc/share/doc
Removing empty /nix/store/9bz1nl95pixiay8wb6yp62gg1170r9gd-soxr-0.1.3/share/ and (possibly) its parents
Patching '/nix/store/9bz1nl95pixiay8wb6yp62gg1170r9gd-soxr-0.1.3/lib/pkgconfig/soxr-lsr.pc' includedir to output /nix/store/9bz1nl95pixiay8wb6yp62gg1170r9gd-soxr-0.1.3
Patching '/nix/store/9bz1nl95pixiay8wb6yp62gg1170r9gd-soxr-0.1.3/lib/pkgconfig/soxr.pc' includedir to output /nix/store/9bz1nl95pixiay8wb6yp62gg1170r9gd-soxr-0.1.3
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9bz1nl95pixiay8wb6yp62gg1170r9gd-soxr-0.1.3/lib
patching script interpreter paths in /nix/store/9bz1nl95pixiay8wb6yp62gg1170r9gd-soxr-0.1.3
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/bbbrq0qsfmzrv6d33kv721qj1sxggb95-soxr-0.1.3-doc
/nix/store/9bz1nl95pixiay8wb6yp62gg1170r9gd-soxr-0.1.3
```
