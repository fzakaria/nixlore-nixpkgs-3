From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Tue, 27 Feb 2018 02:49:38 +0000
Message-ID: <35705.c368728816@nixpkgs.nixlore.dev>
In-Reply-To: <35705@nixpkgs.nixlore.dev>
References: <35705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35705#issuecomment-368728816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35705&attempt_id=1df1b60f-3590-469b-81fa-8805973e70a7)

Partial log (click to expand)
```
shrinking /nix/store/56ripzsd448qi43sxv2giafq3p0g42aq-gdbm-1.14.1/bin/gdbm_load
shrinking /nix/store/56ripzsd448qi43sxv2giafq3p0g42aq-gdbm-1.14.1/bin/gdbmtool
shrinking /nix/store/56ripzsd448qi43sxv2giafq3p0g42aq-gdbm-1.14.1/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/56ripzsd448qi43sxv2giafq3p0g42aq-gdbm-1.14.1/lib/libgdbm.so.5.0.0
gzipping man pages under /nix/store/56ripzsd448qi43sxv2giafq3p0g42aq-gdbm-1.14.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/56ripzsd448qi43sxv2giafq3p0g42aq-gdbm-1.14.1/lib  /nix/store/56ripzsd448qi43sxv2giafq3p0g42aq-gdbm-1.14.1/bin
patching script interpreter paths in /nix/store/56ripzsd448qi43sxv2giafq3p0g42aq-gdbm-1.14.1
checking for references to /build in /nix/store/56ripzsd448qi43sxv2giafq3p0g42aq-gdbm-1.14.1...
/nix/store/56ripzsd448qi43sxv2giafq3p0g42aq-gdbm-1.14.1
```
