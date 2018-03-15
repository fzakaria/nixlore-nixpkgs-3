From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poco: 1.8.1 -> 1.9.0
Date: Thu, 15 Mar 2018 09:07:49 +0000
Message-ID: <37081.c373307685@nixpkgs.nixlore.dev>
In-Reply-To: <37081@nixpkgs.nixlore.dev>
References: <37081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37081#issuecomment-373307685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37081&attempt_id=4d4a9fdf-7afe-449c-866a-6fe1e9f1b265)

Attempted: poco

Partial log (click to expand)
```
shrinking /nix/store/rp8vbkpzsvxqazjl13h6qdk6a462q1in-poco-1.9.0/lib/libPocoNet.so.60
shrinking /nix/store/rp8vbkpzsvxqazjl13h6qdk6a462q1in-poco-1.9.0/lib/libPocoUtil.so.60
shrinking /nix/store/rp8vbkpzsvxqazjl13h6qdk6a462q1in-poco-1.9.0/lib/libPocoJSON.so.60
shrinking /nix/store/rp8vbkpzsvxqazjl13h6qdk6a462q1in-poco-1.9.0/lib/libPocoXML.so.60
shrinking /nix/store/rp8vbkpzsvxqazjl13h6qdk6a462q1in-poco-1.9.0/lib/libPocoEncodings.so.60
shrinking /nix/store/rp8vbkpzsvxqazjl13h6qdk6a462q1in-poco-1.9.0/lib/libPocoFoundation.so.60
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rp8vbkpzsvxqazjl13h6qdk6a462q1in-poco-1.9.0/lib  /nix/store/rp8vbkpzsvxqazjl13h6qdk6a462q1in-poco-1.9.0/bin
patching script interpreter paths in /nix/store/rp8vbkpzsvxqazjl13h6qdk6a462q1in-poco-1.9.0
checking for references to /build in /nix/store/rp8vbkpzsvxqazjl13h6qdk6a462q1in-poco-1.9.0...
```
