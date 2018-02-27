From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpcli: 3.1 -> 3.2
Date: Tue, 27 Feb 2018 05:21:18 +0000
Message-ID: <35745.c368751080@nixpkgs.nixlore.dev>
In-Reply-To: <35745@nixpkgs.nixlore.dev>
References: <35745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35745#issuecomment-368751080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35745&attempt_id=5d8efc68-b332-4cad-90da-e984a9d1f80c)

Partial log (click to expand)
```
building path(s) ‘/nix/store/4x18w356x6ah895mfb17ascylzpp64py-kpcli-3.2’
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4x18w356x6ah895mfb17ascylzpp64py-kpcli-3.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4x18w356x6ah895mfb17ascylzpp64py-kpcli-3.2/bin 
patching script interpreter paths in /nix/store/4x18w356x6ah895mfb17ascylzpp64py-kpcli-3.2
/nix/store/4x18w356x6ah895mfb17ascylzpp64py-kpcli-3.2/bin/.kpcli-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-kpcli-3.2.drv-0 in /nix/store/4x18w356x6ah895mfb17ascylzpp64py-kpcli-3.2...
/nix/store/4x18w356x6ah895mfb17ascylzpp64py-kpcli-3.2
```
