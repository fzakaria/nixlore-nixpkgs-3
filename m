From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stfl: 0.22 -> 0.24
Date: Wed, 28 Feb 2018 04:22:37 +0000
Message-ID: <36035.c369117160@nixpkgs.nixlore.dev>
In-Reply-To: <36035@nixpkgs.nixlore.dev>
References: <36035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36035#issuecomment-369117160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36035&attempt_id=48bfa362-0840-404c-9ff1-a2ce485c882d)

Partial log (click to expand)
```
install -m 644 libstfl.a /nix/store/rznscfzpdini23nfavqfscjbdlqfqvgq-stfl-0.24""/lib
install -m 644 stfl.h /nix/store/rznscfzpdini23nfavqfscjbdlqfqvgq-stfl-0.24""/include/
install -m 644 stfl.pc /nix/store/rznscfzpdini23nfavqfscjbdlqfqvgq-stfl-0.24""/lib/pkgconfig/
install -m 644 libstfl.so.0.24 /nix/store/rznscfzpdini23nfavqfscjbdlqfqvgq-stfl-0.24""/lib
ln -fs libstfl.so.0.24 /nix/store/rznscfzpdini23nfavqfscjbdlqfqvgq-stfl-0.24""/lib/libstfl.so
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rznscfzpdini23nfavqfscjbdlqfqvgq-stfl-0.24/lib
patching script interpreter paths in /nix/store/rznscfzpdini23nfavqfscjbdlqfqvgq-stfl-0.24
/nix/store/rznscfzpdini23nfavqfscjbdlqfqvgq-stfl-0.24
```
