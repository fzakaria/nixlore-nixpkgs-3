From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elisa: 0.1 -> 0.1.80
Date: Fri, 15 Jun 2018 17:33:30 +0000
Message-ID: <42062.c397691316@nixpkgs.nixlore.dev>
In-Reply-To: <42062@nixpkgs.nixlore.dev>
References: <42062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42062#issuecomment-397691316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42062&attempt_id=a9ba63ff-eef7-4ae7-9385-4c68dc4646cc)

Attempted: elisa

Partial log (click to expand)
```
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rs71nq5s980fpvk6wn2s7z07d9gzbawr-kinit-5.46.0/lib
patching script interpreter paths in /nix/store/rs71nq5s980fpvk6wn2s7z07d9gzbawr-kinit-5.46.0
checking for references to /build in /nix/store/rs71nq5s980fpvk6wn2s7z07d9gzbawr-kinit-5.46.0...
Moving /nix/store/rs71nq5s980fpvk6wn2s7z07d9gzbawr-kinit-5.46.0/lib/libexec/kf5/start_kdeinit to /nix/store/q8f2yas4zc66ahsrkfa44prj8fdc1h67-kinit-5.46.0-bin/lib/libexec/kf5/start_kdeinit
rmdir: failed to remove '/nix/store/rs71nq5s980fpvk6wn2s7z07d9gzbawr-kinit-5.46.0/lib/libexec/kf5': Directory not empty
postPatchMkspecs
postPatchMkspecs
cannot build derivation '/nix/store/mlzxiwmpqp0cciz4i7xa56lc5bl77diz-elisa-0.1.80.drv': 2 dependencies couldn't be built
error: build of '/nix/store/mlzxiwmpqp0cciz4i7xa56lc5bl77diz-elisa-0.1.80.drv' failed
```
