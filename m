From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: 0.3.2 -> 0.3.95
Date: Tue, 24 Jul 2018 22:07:15 +0000
Message-ID: <43754.c407568002@nixpkgs.nixlore.dev>
In-Reply-To: <43754@nixpkgs.nixlore.dev>
References: <43754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-407568002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43754&attempt_id=16927cda-c275-4272-89f9-4a99df93af98)

Attempted: rawtherapee, photivo, gimpPlugins.ufraw, digikam

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/98yanwd25f31wpzxq42pyrdcsdwkcb9g-oxygen-5.13.2
shrinking /nix/store/98yanwd25f31wpzxq42pyrdcsdwkcb9g-oxygen-5.13.2/lib/liboxygenstyle5.so.5.13.2
shrinking /nix/store/98yanwd25f31wpzxq42pyrdcsdwkcb9g-oxygen-5.13.2/lib/liboxygenstyleconfig5.so.5.13.2
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/98yanwd25f31wpzxq42pyrdcsdwkcb9g-oxygen-5.13.2/lib
patching script interpreter paths in /nix/store/98yanwd25f31wpzxq42pyrdcsdwkcb9g-oxygen-5.13.2
checking for references to /build in /nix/store/98yanwd25f31wpzxq42pyrdcsdwkcb9g-oxygen-5.13.2...
postPatchMkspecs
cannot build derivation '/nix/store/qc63lpbs463hq1ssr0lll582j6b7w46p-digikam-5.9.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/qc63lpbs463hq1ssr0lll582j6b7w46p-digikam-5.9.0.drv' failed
```
