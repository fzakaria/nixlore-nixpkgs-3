From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.3.1.0 -> 3.4.0.0
Date: Sun, 06 May 2018 06:56:36 +0000
Message-ID: <40024.c386858652@nixpkgs.nixlore.dev>
In-Reply-To: <40024@nixpkgs.nixlore.dev>
References: <40024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40024#issuecomment-386858652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40024&attempt_id=544af171-7948-4476-9b31-111c7cc56746)

Attempted: emby

Partial log (click to expand)
```
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/117lp15zpk1fmzc3caa63gq0q7jwbnvq-emby-3.4.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/117lp15zpk1fmzc3caa63gq0q7jwbnvq-emby-3.4.0.0/bin
patching script interpreter paths in /nix/store/117lp15zpk1fmzc3caa63gq0q7jwbnvq-emby-3.4.0.0
checking for references to /build in /nix/store/117lp15zpk1fmzc3caa63gq0q7jwbnvq-emby-3.4.0.0...
/nix/store/117lp15zpk1fmzc3caa63gq0q7jwbnvq-emby-3.4.0.0
```
