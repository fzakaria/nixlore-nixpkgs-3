From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpdfview: port to qt5
Date: Mon, 23 Apr 2018 18:13:29 +0000
Message-ID: <37986.c383671328@nixpkgs.nixlore.dev>
In-Reply-To: <37986@nixpkgs.nixlore.dev>
References: <37986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37986#issuecomment-383671328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37986&attempt_id=16afc728-9403-4daf-a466-664b20c66c3f)

Attempted: qpdfview

Partial log (click to expand)
```
shrinking /nix/store/p7fm795r7lrl84i4i2kkwkgiwl01lncz-qpdfview-0.4.16/bin/qpdfview
gzipping man pages under /nix/store/p7fm795r7lrl84i4i2kkwkgiwl01lncz-qpdfview-0.4.16/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7fm795r7lrl84i4i2kkwkgiwl01lncz-qpdfview-0.4.16/lib  /nix/store/p7fm795r7lrl84i4i2kkwkgiwl01lncz-qpdfview-0.4.16/bin
patching script interpreter paths in /nix/store/p7fm795r7lrl84i4i2kkwkgiwl01lncz-qpdfview-0.4.16
checking for references to /build in /nix/store/p7fm795r7lrl84i4i2kkwkgiwl01lncz-qpdfview-0.4.16...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/p7fm795r7lrl84i4i2kkwkgiwl01lncz-qpdfview-0.4.16
```
