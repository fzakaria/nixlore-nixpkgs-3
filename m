From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 0.5.0 -> 0.5.1
Date: Sun, 04 Mar 2018 04:19:18 +0000
Message-ID: <36271.c370200902@nixpkgs.nixlore.dev>
In-Reply-To: <36271@nixpkgs.nixlore.dev>
References: <36271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36271#issuecomment-370200902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36271&attempt_id=37054049-6bd8-4b1a-bb2e-e8d717e0709b)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6z8q082sjb3091ailx3xl2r7c8i8raxv-flameshot-0.5.1
shrinking /nix/store/6z8q082sjb3091ailx3xl2r7c8i8raxv-flameshot-0.5.1/bin/flameshot
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6z8q082sjb3091ailx3xl2r7c8i8raxv-flameshot-0.5.1/bin 
patching script interpreter paths in /nix/store/6z8q082sjb3091ailx3xl2r7c8i8raxv-flameshot-0.5.1
checking for references to /tmp/nix-build-flameshot-0.5.1.drv-0 in /nix/store/6z8q082sjb3091ailx3xl2r7c8i8raxv-flameshot-0.5.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/6z8q082sjb3091ailx3xl2r7c8i8raxv-flameshot-0.5.1
```
