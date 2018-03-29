From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.phonon: 4.9.1 -> 4.10.0
Date: Thu, 29 Mar 2018 19:16:31 +0000
Message-ID: <38063.c377342938@nixpkgs.nixlore.dev>
In-Reply-To: <38063@nixpkgs.nixlore.dev>
References: <38063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38063#issuecomment-377342938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38063&attempt_id=e1b553ec-1633-4eef-878e-f12bf3ede379)

Attempted: libsForQt5.phonon

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ingbb4frmxianhdwd1q5c2ii77dfqhrm-phonon-qt5-4.10.0/lib
patching script interpreter paths in /nix/store/ingbb4frmxianhdwd1q5c2ii77dfqhrm-phonon-qt5-4.10.0
checking for references to /build in /nix/store/ingbb4frmxianhdwd1q5c2ii77dfqhrm-phonon-qt5-4.10.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/0i54wax759zfidxvb3qxzbwnirch555r-phonon-qt5-4.10.0-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0i54wax759zfidxvb3qxzbwnirch555r-phonon-qt5-4.10.0-dev/lib
patching script interpreter paths in /nix/store/0i54wax759zfidxvb3qxzbwnirch555r-phonon-qt5-4.10.0-dev
checking for references to /build in /nix/store/0i54wax759zfidxvb3qxzbwnirch555r-phonon-qt5-4.10.0-dev...
postPatchMkspecs
/nix/store/ingbb4frmxianhdwd1q5c2ii77dfqhrm-phonon-qt5-4.10.0
```
