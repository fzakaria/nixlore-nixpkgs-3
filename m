From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIMP 2.10
Date: Sun, 29 Apr 2018 07:30:37 +0000
Message-ID: <37915.c385231955@nixpkgs.nixlore.dev>
In-Reply-To: <37915@nixpkgs.nixlore.dev>
References: <37915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37915#issuecomment-385231955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37915&attempt_id=ba3761ce-da97-49de-9ded-a040e5961ace)

Attempted: gdk_pixbuf, gegl_0_4, gimp, gimpPlugins.lqrPlugin, gmic, mypaint-brushes, ufraw

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/06q3z5ninbdavyvj6xsggiz38vc9m38a-gmic-2.2.2-gimpPlugin/lib
patching script interpreter paths in /nix/store/06q3z5ninbdavyvj6xsggiz38vc9m38a-gmic-2.2.2-gimpPlugin
checking for references to /build in /nix/store/06q3z5ninbdavyvj6xsggiz38vc9m38a-gmic-2.2.2-gimpPlugin...
/nix/store/fs32hdcj3rqnkyv60q3zj4dxg67wwa39-gdk-pixbuf-2.36.7
/nix/store/71lv2sqsprg112m2232k9dbmdlsrkzrd-gegl-0.4.0
/nix/store/zd6schw9zdd9rpm6m32w08y4d5ihf2fb-gimp-2.10.0
/nix/store/0xafi66zigx25gs88in1j2hq3chhryhz-lqr-plugin-0.6.1-gimp-2.10.0-plugin
/nix/store/1ind19q8dgjyznc3cqxdvi9cl0gy3fzj-gmic-2.2.2
/nix/store/d2wyjn2g58vj99xfz48414yb38gnag5z-mypaint-brushes-1.3.0
/nix/store/8ky93jprirzxsf9r612r46i2mydsmd32-ufraw-0.22
```
