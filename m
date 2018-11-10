From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20181009 -> 20181018
Date: Sat, 10 Nov 2018 10:01:48 +0000
Message-ID: <50152.c437572565@nixpkgs.nixlore.dev>
In-Reply-To: <50152@nixpkgs.nixlore.dev>
References: <50152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50152#issuecomment-437572565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50152&attempt_id=3d43b9db-09eb-497c-8750-298d774379e6)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/688bawlp4ya7p0da8lm4984p248d5cmr-chirp-daily-20181018
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/688bawlp4ya7p0da8lm4984p248d5cmr-chirp-daily-20181018/bin
patching script interpreter paths in /nix/store/688bawlp4ya7p0da8lm4984p248d5cmr-chirp-daily-20181018
/nix/store/688bawlp4ya7p0da8lm4984p248d5cmr-chirp-daily-20181018/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
/nix/store/688bawlp4ya7p0da8lm4984p248d5cmr-chirp-daily-20181018/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
checking for references to /build in /nix/store/688bawlp4ya7p0da8lm4984p248d5cmr-chirp-daily-20181018...
/nix/store/688bawlp4ya7p0da8lm4984p248d5cmr-chirp-daily-20181018
```
