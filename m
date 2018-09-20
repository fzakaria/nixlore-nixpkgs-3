From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxSVG: 1.5.14 -> 1.5.15
Date: Thu, 20 Sep 2018 09:26:04 +0000
Message-ID: <46944.c423110073@nixpkgs.nixlore.dev>
In-Reply-To: <46944@nixpkgs.nixlore.dev>
References: <46944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46944#issuecomment-423110073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46944&attempt_id=0608e640-3a7a-4e4b-9217-06158bb35e2a)

Attempted: wxSVG

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kq83yni7jnmbjxhzgb17bixyv72ya1qr-wxSVG-1.5.15
shrinking /nix/store/kq83yni7jnmbjxhzgb17bixyv72ya1qr-wxSVG-1.5.15/bin/svgview
shrinking /nix/store/kq83yni7jnmbjxhzgb17bixyv72ya1qr-wxSVG-1.5.15/lib/libwxsvg.so.3.11.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kq83yni7jnmbjxhzgb17bixyv72ya1qr-wxSVG-1.5.15/lib  /nix/store/kq83yni7jnmbjxhzgb17bixyv72ya1qr-wxSVG-1.5.15/bin
patching script interpreter paths in /nix/store/kq83yni7jnmbjxhzgb17bixyv72ya1qr-wxSVG-1.5.15
checking for references to /build in /nix/store/kq83yni7jnmbjxhzgb17bixyv72ya1qr-wxSVG-1.5.15...
/nix/store/kq83yni7jnmbjxhzgb17bixyv72ya1qr-wxSVG-1.5.15
```
