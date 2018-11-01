From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Thu, 01 Nov 2018 16:42:06 +0000
Message-ID: <46844.c435103580@nixpkgs.nixlore.dev>
In-Reply-To: <46844@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#issuecomment-435103580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46844&attempt_id=a3095506-fe1c-41ac-8a61-ab921d2a0ff4)

Attempted: gImageReader

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/llwd0cy6c7l83l9zkxqaqnxlgm88ll68-gImageReader-3.2.99/bin/gimagereader-gtk
shrinking RPATHs of ELF executables and libraries in /nix/store/llwd0cy6c7l83l9zkxqaqnxlgm88ll68-gImageReader-3.2.99
shrinking /nix/store/llwd0cy6c7l83l9zkxqaqnxlgm88ll68-gImageReader-3.2.99/bin/.gimagereader-gtk-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/llwd0cy6c7l83l9zkxqaqnxlgm88ll68-gImageReader-3.2.99/bin
patching script interpreter paths in /nix/store/llwd0cy6c7l83l9zkxqaqnxlgm88ll68-gImageReader-3.2.99
checking for references to /build in /nix/store/llwd0cy6c7l83l9zkxqaqnxlgm88ll68-gImageReader-3.2.99...
/nix/store/llwd0cy6c7l83l9zkxqaqnxlgm88ll68-gImageReader-3.2.99
```
