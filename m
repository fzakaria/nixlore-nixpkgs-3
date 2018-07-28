From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backports: onboard: fix missing typelibs
Date: Sat, 28 Jul 2018 04:33:29 +0000
Message-ID: <44169.c408581933@nixpkgs.nixlore.dev>
In-Reply-To: <44169@nixpkgs.nixlore.dev>
References: <44169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44169#issuecomment-408581933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44169&attempt_id=d85affbe-3612-4abd-bf49-bc2b62048d9f)

Attempted: onboard

Partial log (click to expand)
```
shrinking /nix/store/i7cjhxf3p320cjqrsl3wfg0zag1idfjz-onboard-1.4.1/lib/python3.6/site-packages/Onboard/osk.cpython-36m-x86_64-linux-gnu.so
gzipping man pages under /nix/store/i7cjhxf3p320cjqrsl3wfg0zag1idfjz-onboard-1.4.1/share/man/
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i7cjhxf3p320cjqrsl3wfg0zag1idfjz-onboard-1.4.1/lib  /nix/store/i7cjhxf3p320cjqrsl3wfg0zag1idfjz-onboard-1.4.1/bin
patching script interpreter paths in /nix/store/i7cjhxf3p320cjqrsl3wfg0zag1idfjz-onboard-1.4.1
checking for references to /build in /nix/store/i7cjhxf3p320cjqrsl3wfg0zag1idfjz-onboard-1.4.1...
Wrapping program /nix/store/i7cjhxf3p320cjqrsl3wfg0zag1idfjz-onboard-1.4.1/bin/onboard
Wrapping program /nix/store/i7cjhxf3p320cjqrsl3wfg0zag1idfjz-onboard-1.4.1/bin/onboard-settings
wrapping `/nix/store/i7cjhxf3p320cjqrsl3wfg0zag1idfjz-onboard-1.4.1/bin/.onboard-wrapped'...
wrapping `/nix/store/i7cjhxf3p320cjqrsl3wfg0zag1idfjz-onboard-1.4.1/bin/.onboard-settings-wrapped'...
```
