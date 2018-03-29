From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvisio: 0.1.3 -> 0.1.6
Date: Thu, 29 Mar 2018 23:38:44 +0000
Message-ID: <38088.c377404365@nixpkgs.nixlore.dev>
In-Reply-To: <38088@nixpkgs.nixlore.dev>
References: <38088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38088#issuecomment-377404365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38088&attempt_id=498edb6e-9e61-45a3-a84a-919de67081f5)

Attempted: libvisio

Partial log (click to expand)
```
shrinking /nix/store/rjw01knr1a743fjk16s3q27chan5i9s9-libvisio-0.1.6/bin/vss2xhtml
shrinking /nix/store/rjw01knr1a743fjk16s3q27chan5i9s9-libvisio-0.1.6/bin/vsd2xhtml
shrinking /nix/store/rjw01knr1a743fjk16s3q27chan5i9s9-libvisio-0.1.6/bin/vss2raw
shrinking /nix/store/rjw01knr1a743fjk16s3q27chan5i9s9-libvisio-0.1.6/bin/vsd2raw
shrinking /nix/store/rjw01knr1a743fjk16s3q27chan5i9s9-libvisio-0.1.6/lib/libvisio-0.1.so.1.0.6
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rjw01knr1a743fjk16s3q27chan5i9s9-libvisio-0.1.6/lib  /nix/store/rjw01knr1a743fjk16s3q27chan5i9s9-libvisio-0.1.6/bin
patching script interpreter paths in /nix/store/rjw01knr1a743fjk16s3q27chan5i9s9-libvisio-0.1.6
checking for references to /build in /nix/store/rjw01knr1a743fjk16s3q27chan5i9s9-libvisio-0.1.6...
/nix/store/rjw01knr1a743fjk16s3q27chan5i9s9-libvisio-0.1.6
```
