From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build of acl and attr from source with unstable Nix
Date: Thu, 15 Feb 2018 20:30:46 +0000
Message-ID: <35016.c366052149@nixpkgs.nixlore.dev>
In-Reply-To: <35016@nixpkgs.nixlore.dev>
References: <35016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35016#issuecomment-366052149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35016&attempt_id=dc4b38c4-ce52-4b7e-bdfc-fed7dfe1e665)

Partial log (click to expand)
```
checking for references to /build in /nix/store/p46yl5ffj1x6zia8k8vn3hkpjn9s3zna-acl-2.2.52...
shrinking RPATHs of ELF executables and libraries in /nix/store/xyb6mw4qqhizfj62ss2iw7vp0i8zykz4-acl-2.2.52-man
gzipping man pages under /nix/store/xyb6mw4qqhizfj62ss2iw7vp0i8zykz4-acl-2.2.52-man/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/xyb6mw4qqhizfj62ss2iw7vp0i8zykz4-acl-2.2.52-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/hibx18702bmwikpghiqnck7vx0asfhkg-acl-2.2.52-doc
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/hibx18702bmwikpghiqnck7vx0asfhkg-acl-2.2.52-doc...
/nix/store/a0lqqsfwl6ralsl77xvr9lpdn4sv97cw-acl-2.2.52-bin
/nix/store/ll7fmhmzh78hbli5pkbwwpyh1l9jm96j-attr-2.4.47-bin
```
