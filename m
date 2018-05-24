From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.typing-extensions: init at 3.6.5
Date: Thu, 24 May 2018 11:11:43 +0000
Message-ID: <40983.c391676647@nixpkgs.nixlore.dev>
In-Reply-To: <40983@nixpkgs.nixlore.dev>
References: <40983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40983#issuecomment-391676647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40983&attempt_id=fd53ffb7-5ba5-45f8-8903-bac054d56bcc)

Attempted: python2.pkgs.typing-extensions, python3.pkgs.typing-extensions

Partial log (click to expand)
```
Successfully installed typing-extensions-3.6.5
/build/typing_extensions-3.6.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pn1i703zzdcyszy4z69axllall5q76ys-python3.6-typing_extensions-3.6.5
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pn1i703zzdcyszy4z69axllall5q76ys-python3.6-typing_extensions-3.6.5/lib
patching script interpreter paths in /nix/store/pn1i703zzdcyszy4z69axllall5q76ys-python3.6-typing_extensions-3.6.5
checking for references to /build in /nix/store/pn1i703zzdcyszy4z69axllall5q76ys-python3.6-typing_extensions-3.6.5...
/nix/store/d0p5f19z64yyw0bd31an6avckzlg3wik-python2.7-typing_extensions-3.6.5
/nix/store/pn1i703zzdcyszy4z69axllall5q76ys-python3.6-typing_extensions-3.6.5
```
