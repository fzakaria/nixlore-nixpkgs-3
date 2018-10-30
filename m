From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libva{,-utils}: 2.1.0 -> 2.3.0, bump vaapiIntel to 2.2.0 since no 2.3.0
Date: Tue, 30 Oct 2018 22:56:03 +0000
Message-ID: <49493.c434499802@nixpkgs.nixlore.dev>
In-Reply-To: <49493@nixpkgs.nixlore.dev>
References: <49493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49493#issuecomment-434499802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49493&attempt_id=c4f89efe-9c3a-4602-854b-c28d39c3c00d)

Attempted: libva, libva-utils

The following builds were skipped because they don't evaluate on aarch64-linux: intel-gpu-tools, vaapiIntel

Partial log (click to expand)
```
shrinking /nix/store/m5warnmbdjaifk176hb59x4yz6r6vrph-libva-utils-2.3.0/bin/mpeg2vaenc
shrinking /nix/store/m5warnmbdjaifk176hb59x4yz6r6vrph-libva-utils-2.3.0/bin/avcenc
shrinking /nix/store/m5warnmbdjaifk176hb59x4yz6r6vrph-libva-utils-2.3.0/bin/loadjpeg
shrinking /nix/store/m5warnmbdjaifk176hb59x4yz6r6vrph-libva-utils-2.3.0/bin/mpeg2vldemo
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m5warnmbdjaifk176hb59x4yz6r6vrph-libva-utils-2.3.0/bin
patching script interpreter paths in /nix/store/m5warnmbdjaifk176hb59x4yz6r6vrph-libva-utils-2.3.0
checking for references to /build in /nix/store/m5warnmbdjaifk176hb59x4yz6r6vrph-libva-utils-2.3.0...
/nix/store/znr8fig2gwl4k15kw7zlrbq6q77gi4w2-libva-2.3.0-dev
/nix/store/m5warnmbdjaifk176hb59x4yz6r6vrph-libva-utils-2.3.0
```
