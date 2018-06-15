From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elisa: 0.1 -> 0.1.80
Date: Fri, 15 Jun 2018 13:03:57 +0000
Message-ID: <42062.c397613601@nixpkgs.nixlore.dev>
In-Reply-To: <42062@nixpkgs.nixlore.dev>
References: <42062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42062#issuecomment-397613601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42062&attempt_id=488da40a-ca02-4d0e-bcdd-caff1d4f59c9)

Attempted: elisa

Partial log (click to expand)
```
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aqyidx9c5frbx18bj0ks5wxqhirw1gww-kinit-5.46.0/lib
patching script interpreter paths in /nix/store/aqyidx9c5frbx18bj0ks5wxqhirw1gww-kinit-5.46.0
checking for references to /build in /nix/store/aqyidx9c5frbx18bj0ks5wxqhirw1gww-kinit-5.46.0...
Moving /nix/store/aqyidx9c5frbx18bj0ks5wxqhirw1gww-kinit-5.46.0/lib/libexec/kf5/start_kdeinit to /nix/store/g5pymk03fkdawyvg6z5mk8d0lq3ma0y7-kinit-5.46.0-bin/lib/libexec/kf5/start_kdeinit
rmdir: failed to remove '/nix/store/aqyidx9c5frbx18bj0ks5wxqhirw1gww-kinit-5.46.0/lib/libexec/kf5': Directory not empty
postPatchMkspecs
postPatchMkspecs
cannot build derivation '/nix/store/1aq58zcwlx2ikvqangk7hjb8py8kqajj-elisa-0.1.80.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1aq58zcwlx2ikvqangk7hjb8py8kqajj-elisa-0.1.80.drv' failed
```
