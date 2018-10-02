From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 1.7.0 -> 1.7.1
Date: Tue, 02 Oct 2018 13:54:44 +0000
Message-ID: <47660.c426282680@nixpkgs.nixlore.dev>
In-Reply-To: <47660@nixpkgs.nixlore.dev>
References: <47660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47660#issuecomment-426282680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47660&attempt_id=60fbe3df-5940-4ee1-b29f-ace6a2b620ca)

Attempted: traefik

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x0pzi35zxaipp5qdjwxczmshas4vm6vg-traefik-1.7.1-bin
shrinking /nix/store/x0pzi35zxaipp5qdjwxczmshas4vm6vg-traefik-1.7.1-bin/bin/traefik
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x0pzi35zxaipp5qdjwxczmshas4vm6vg-traefik-1.7.1-bin/bin
patching script interpreter paths in /nix/store/x0pzi35zxaipp5qdjwxczmshas4vm6vg-traefik-1.7.1-bin
checking for references to /build in /nix/store/x0pzi35zxaipp5qdjwxczmshas4vm6vg-traefik-1.7.1-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/x0pzi35zxaipp5qdjwxczmshas4vm6vg-traefik-1.7.1-bin
```
