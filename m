From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add enableStatic argument
Date: Fri, 22 Jun 2018 16:17:47 +0000
Message-ID: <42380.c399497952@nixpkgs.nixlore.dev>
In-Reply-To: <42380@nixpkgs.nixlore.dev>
References: <42380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42380#issuecomment-399497952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42380&attempt_id=35024533-aa04-4c5d-82a8-b8f4eaa0aefc)

Attempted: libxml2Static

Partial log (click to expand)
```
checking for references to /build in /nix/store/gjavhbvx1wygrq8p3lr7dzd0f6ilq2sc-libxml2-2.9.8-py...
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
Moving /nix/store/k8h9qa1nnqh2mqs4gmd70c8c4pk7dc76-libxml2-2.9.8-bin/bin/xml2-config to /nix/store/s5sisxnjjs75mwyd50j1dg1f4d3c9r01-libxml2-2.9.8-dev/bin/xml2-config
rmdir: failed to remove '/nix/store/k8h9qa1nnqh2mqs4gmd70c8c4pk7dc76-libxml2-2.9.8-bin/bin': Directory not empty
Moving /nix/store/1as40jjng7zhy7g05p8d3mhm3j9pakd5-libxml2-2.9.8/lib/xml2Conf.sh to /nix/store/s5sisxnjjs75mwyd50j1dg1f4d3c9r01-libxml2-2.9.8-dev/lib/xml2Conf.sh
rmdir: failed to remove '/nix/store/1as40jjng7zhy7g05p8d3mhm3j9pakd5-libxml2-2.9.8/lib': Directory not empty
Moving /nix/store/avrw2chp2wk9i4rrp6k3plak5hp53npb-libxml2-2.9.8-man/share/man/man1 to /nix/store/k8h9qa1nnqh2mqs4gmd70c8c4pk7dc76-libxml2-2.9.8-bin/share/man/man1
rmdir: failed to remove '/nix/store/avrw2chp2wk9i4rrp6k3plak5hp53npb-libxml2-2.9.8-man/share/man': Directory not empty
Moving /nix/store/1as40jjng7zhy7g05p8d3mhm3j9pakd5-libxml2-2.9.8/lib/libxml2.a to /nix/store/w0rzjl6sn1gpcqaa29hlczxn31s3z89f-libxml2-2.9.8-static/lib/libxml2.a
rmdir: failed to remove '/nix/store/1as40jjng7zhy7g05p8d3mhm3j9pakd5-libxml2-2.9.8/lib': Directory not empty
```
