From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ephoto: add dependency on mesa_noglu.dev
Date: Fri, 21 Sep 2018 16:05:21 +0000
Message-ID: <47136.c423587177@nixpkgs.nixlore.dev>
In-Reply-To: <47136@nixpkgs.nixlore.dev>
References: <47136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47136#issuecomment-423587177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47136&attempt_id=348baab0-9864-4daf-919c-528d21e30b1b)

Attempted: enlightenment.ephoto

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sms2mfvmasr5fhrnrxf7gnzswm9bm8wj-ephoto-1.5
shrinking /nix/store/sms2mfvmasr5fhrnrxf7gnzswm9bm8wj-ephoto-1.5/lib/ephoto/ephoto_thumbnail
shrinking /nix/store/sms2mfvmasr5fhrnrxf7gnzswm9bm8wj-ephoto-1.5/bin/ephoto
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sms2mfvmasr5fhrnrxf7gnzswm9bm8wj-ephoto-1.5/lib  /nix/store/sms2mfvmasr5fhrnrxf7gnzswm9bm8wj-ephoto-1.5/bin
patching script interpreter paths in /nix/store/sms2mfvmasr5fhrnrxf7gnzswm9bm8wj-ephoto-1.5
checking for references to /build in /nix/store/sms2mfvmasr5fhrnrxf7gnzswm9bm8wj-ephoto-1.5...
/nix/store/sms2mfvmasr5fhrnrxf7gnzswm9bm8wj-ephoto-1.5
```
