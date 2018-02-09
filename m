From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffpdf: move to using qt5
Date: Fri, 09 Feb 2018 13:14:34 +0000
Message-ID: <34676.c364430387@nixpkgs.nixlore.dev>
In-Reply-To: <34676@nixpkgs.nixlore.dev>
References: <34676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34676#issuecomment-364430387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34676&attempt_id=27d0f010-20c5-4af9-8742-f0307d1bcd6f)

Partial log (click to expand)
```
shrinking /nix/store/ccbc22zbbj7pr4ys67p34p1f9vb37b3s-diffpdf-2.1.3/bin/diffpdf
gzipping man pages under /nix/store/ccbc22zbbj7pr4ys67p34p1f9vb37b3s-diffpdf-2.1.3/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ccbc22zbbj7pr4ys67p34p1f9vb37b3s-diffpdf-2.1.3/bin 
patching script interpreter paths in /nix/store/ccbc22zbbj7pr4ys67p34p1f9vb37b3s-diffpdf-2.1.3
checking for references to /tmp/nix-build-diffpdf-2.1.3.drv-0 in /nix/store/ccbc22zbbj7pr4ys67p34p1f9vb37b3s-diffpdf-2.1.3...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/ccbc22zbbj7pr4ys67p34p1f9vb37b3s-diffpdf-2.1.3
```
