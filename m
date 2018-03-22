From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: 3.5.1 -> 3.6.0
Date: Thu, 22 Mar 2018 21:29:47 +0000
Message-ID: <37660.c375464045@nixpkgs.nixlore.dev>
In-Reply-To: <37660@nixpkgs.nixlore.dev>
References: <37660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37660#issuecomment-375464045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37660&attempt_id=265ae48c-fe7d-411f-a400-2939f36e82a6)

Attempted: kid3

Partial log (click to expand)
```
shrinking /nix/store/d1phv1wxpdym2dh2ac7cfm9564xig3mv-kid3-3.6.0/lib/kid3/plugins/libmusicbrainzimport.so
shrinking /nix/store/d1phv1wxpdym2dh2ac7cfm9564xig3mv-kid3-3.6.0/lib/kid3/plugins/libfreedbimport.so
shrinking /nix/store/d1phv1wxpdym2dh2ac7cfm9564xig3mv-kid3-3.6.0/lib/kid3/plugins/libdiscogsimport.so
shrinking /nix/store/d1phv1wxpdym2dh2ac7cfm9564xig3mv-kid3-3.6.0/lib/kid3/plugins/libamazonimport.so
gzipping man pages under /nix/store/d1phv1wxpdym2dh2ac7cfm9564xig3mv-kid3-3.6.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d1phv1wxpdym2dh2ac7cfm9564xig3mv-kid3-3.6.0/lib  /nix/store/d1phv1wxpdym2dh2ac7cfm9564xig3mv-kid3-3.6.0/bin
patching script interpreter paths in /nix/store/d1phv1wxpdym2dh2ac7cfm9564xig3mv-kid3-3.6.0
checking for references to /build in /nix/store/d1phv1wxpdym2dh2ac7cfm9564xig3mv-kid3-3.6.0...
/nix/store/d1phv1wxpdym2dh2ac7cfm9564xig3mv-kid3-3.6.0
```
