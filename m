From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: maintenance 1.40.11 -> 1.40.12
Date: Tue, 20 Feb 2018 20:49:17 +0000
Message-ID: <35237.c367114259@nixpkgs.nixlore.dev>
In-Reply-To: <35237@nixpkgs.nixlore.dev>
References: <35237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35237#issuecomment-367114259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35237&attempt_id=b02cc8f6-3f0a-41a6-b627-211980f3b275)

Partial log (click to expand)
```
shrinking /nix/store/wpbxdf9c3j1ydryahdhg60f1r7wmgysy-pango-1.40.12/lib/libpangoxft-1.0.so.0.4000.12
shrinking /nix/store/wpbxdf9c3j1ydryahdhg60f1r7wmgysy-pango-1.40.12/lib/libpangoft2-1.0.so.0.4000.12
shrinking /nix/store/wpbxdf9c3j1ydryahdhg60f1r7wmgysy-pango-1.40.12/lib/libpango-1.0.so.0.4000.12
stripping (with flags -S) in /nix/store/wpbxdf9c3j1ydryahdhg60f1r7wmgysy-pango-1.40.12/lib
patching script interpreter paths in /nix/store/wpbxdf9c3j1ydryahdhg60f1r7wmgysy-pango-1.40.12
checking for references to /build in /nix/store/wpbxdf9c3j1ydryahdhg60f1r7wmgysy-pango-1.40.12...
shrinking RPATHs of ELF executables and libraries in /nix/store/zx91343jc88a52f2r13dkagi4807spcj-pango-1.40.12-devdoc
patching script interpreter paths in /nix/store/zx91343jc88a52f2r13dkagi4807spcj-pango-1.40.12-devdoc
checking for references to /build in /nix/store/zx91343jc88a52f2r13dkagi4807spcj-pango-1.40.12-devdoc...
/nix/store/xmcpb90avffgvfqnd1isshqhl7226cib-pango-1.40.12-bin
```
