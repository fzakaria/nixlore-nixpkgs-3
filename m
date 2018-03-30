From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromaprint: 1.3.2 -> 1.4.3
Date: Fri, 30 Mar 2018 04:30:26 +0000
Message-ID: <38101.c377442488@nixpkgs.nixlore.dev>
In-Reply-To: <38101@nixpkgs.nixlore.dev>
References: <38101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38101#issuecomment-377442488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38101&attempt_id=dea40ad1-3fd2-4a9a-b573-341b17e78dc6)

Attempted: chromaprint

Partial log (click to expand)
```
-- Installing: /nix/store/7jli1dx04ibmhjmv1gq5dnq69drip4bv-chromaprint-1.4.3/lib/libchromaprint.so
-- Installing: /nix/store/7jli1dx04ibmhjmv1gq5dnq69drip4bv-chromaprint-1.4.3/include/chromaprint.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7jli1dx04ibmhjmv1gq5dnq69drip4bv-chromaprint-1.4.3
shrinking /nix/store/7jli1dx04ibmhjmv1gq5dnq69drip4bv-chromaprint-1.4.3/lib/libchromaprint.so.1.4.3
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7jli1dx04ibmhjmv1gq5dnq69drip4bv-chromaprint-1.4.3/lib
patching script interpreter paths in /nix/store/7jli1dx04ibmhjmv1gq5dnq69drip4bv-chromaprint-1.4.3
checking for references to /build in /nix/store/7jli1dx04ibmhjmv1gq5dnq69drip4bv-chromaprint-1.4.3...
/nix/store/7jli1dx04ibmhjmv1gq5dnq69drip4bv-chromaprint-1.4.3
```
