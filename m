From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_gimp:_2.10.6_=E2=86=92_2.10.8?=
Date: Sat, 10 Nov 2018 13:43:42 +0000
Message-ID: <50116.c437584727@nixpkgs.nixlore.dev>
In-Reply-To: <50116@nixpkgs.nixlore.dev>
References: <50116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50116#issuecomment-437584727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50116&attempt_id=1b2d450e-7d0a-49f6-ade7-b55620bdb4d7)

Attempted: babl, gegl_0_4, gimp

Partial log (click to expand)
```


Error: GIMP configuration failed.

  - Error: missing dependency glib-networking
      *** Test for glib-networking failed. This is required.

See the file 'INSTALL' for more help.
builder for '/nix/store/224rj9zc20pmnrnlmxidpbpsrrwaa3kb-gimp-2.10.8.drv' failed with exit code 1
error: build of '/nix/store/224rj9zc20pmnrnlmxidpbpsrrwaa3kb-gimp-2.10.8.drv' failed
```
