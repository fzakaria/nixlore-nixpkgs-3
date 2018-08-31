From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbs: 1.8 -> 1.12
Date: Fri, 31 Aug 2018 19:35:26 +0000
Message-ID: <45877.c417768735@nixpkgs.nixlore.dev>
In-Reply-To: <45877@nixpkgs.nixlore.dev>
References: <45877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45877#issuecomment-417768735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45877&attempt_id=d141075b-ba0e-4d8e-9b21-88cf03d06132)

Attempted: qbs

Partial log (click to expand)
```
shrinking /nix/store/2mxmpfrv03flhaj3fal4dajbm0pki8x6-qbs-1.12/bin/qbs-create-project
shrinking /nix/store/2mxmpfrv03flhaj3fal4dajbm0pki8x6-qbs-1.12/bin/qbs-config-ui
gzipping man pages under /nix/store/2mxmpfrv03flhaj3fal4dajbm0pki8x6-qbs-1.12/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2mxmpfrv03flhaj3fal4dajbm0pki8x6-qbs-1.12/lib  /nix/store/2mxmpfrv03flhaj3fal4dajbm0pki8x6-qbs-1.12/libexec  /nix/store/2mxmpfrv03flhaj3fal4dajbm0pki8x6-qbs-1.12/bin
patching script interpreter paths in /nix/store/2mxmpfrv03flhaj3fal4dajbm0pki8x6-qbs-1.12
checking for references to /build in /nix/store/2mxmpfrv03flhaj3fal4dajbm0pki8x6-qbs-1.12...
postPatchMkspecs
postPatchMkspecs
/nix/store/2mxmpfrv03flhaj3fal4dajbm0pki8x6-qbs-1.12
```
