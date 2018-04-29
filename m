From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIMP 2.10
Date: Sun, 29 Apr 2018 05:41:08 +0000
Message-ID: <37915.c385227537@nixpkgs.nixlore.dev>
In-Reply-To: <37915@nixpkgs.nixlore.dev>
References: <37915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37915#issuecomment-385227537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37915&attempt_id=eb31e553-3d4f-4e4e-a72e-6992f7b0da8a)

Attempted: gdk_pixbuf, gegl_0_4, gimp, gimpPlugins.lqrPlugin, gimpPlugins.ufraw, gmic, mypaint-brushes, ufraw

Partial log (click to expand)
```
       cimg_for(name,pn,char) if (*pn==21) *pn = '('; else if (*pn==22) *pn = ')';
                                                                ^~
                                                                ps
../src/gmic_gimp_gtk.cpp: At global scope:
../src/gmic_gimp_gtk.cpp:573:1: error: expected declaration before '}' token
 }
 ^
ninja: build stopped: subcommand failed.
builder for '/nix/store/7zdxrjlhsdxxb6fq1ljkr6w0mxfp1qqp-gmic-2.2.2.drv' failed with exit code 1
error: build of '/nix/store/7zdxrjlhsdxxb6fq1ljkr6w0mxfp1qqp-gmic-2.2.2.drv' failed
```
