From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_gegl=5F0=5F3:_0.3.26_=E2=86=92_0.3.28?=
Date: Tue, 30 Jan 2018 19:00:04 +0000
Message-ID: <34428.r92680522@nixpkgs.nixlore.dev>
In-Reply-To: <34428@nixpkgs.nixlore.dev>
References: <34428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34428#pullrequestreview-92680522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34428)

Partial log (click to expand)
```
checking for GNU gettext in libintl... yes
checking whether to use NLS... yes
checking where the gettext function comes from... external libintl
checking how to link with libintl... -lintl -Wl,-framework -Wl,CoreFoundation
checking for bind_textdomain_codeset... no
configure: error:
*** Check for bind_textdomain_codeset() failed!  This is required.

builder for '/nix/store/gm6542bs39ng0wqdjzkcs9z807j3cyfh-gegl-0.3.28.drv' failed with exit code 1
error: build of '/nix/store/gm6542bs39ng0wqdjzkcs9z807j3cyfh-gegl-0.3.28.drv' failed
```
