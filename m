From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Mon, 29 Oct 2018 13:15:06 +0000
Message-ID: <49158.c433905177@nixpkgs.nixlore.dev>
In-Reply-To: <49158@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#issuecomment-433905177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49158&attempt_id=e6464967-e040-4429-a13e-2ad4ab060ff1)

Attempted: doh-proxy

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8/lib  /nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8/bin
patching script interpreter paths in /nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8
checking for references to /build in /nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8...
wrapping `/nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8/bin/doh-httpproxy'...
wrapping `/nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8/bin/doh-proxy'...
wrapping `/nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8/bin/doh-stub'...
wrapping `/nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8/bin/doh-client'...
/nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8
```
