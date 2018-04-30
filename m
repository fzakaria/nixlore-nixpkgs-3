From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpdfview: port to qt5
Date: Mon, 30 Apr 2018 00:42:45 +0000
Message-ID: <37986.c385295268@nixpkgs.nixlore.dev>
In-Reply-To: <37986@nixpkgs.nixlore.dev>
References: <37986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37986#issuecomment-385295268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37986&attempt_id=f3070ec7-3836-413c-b2ab-779fc5591b7f)

Attempted: qpdfview

Partial log (click to expand)
```
shrinking /nix/store/r02kk9n7gv4qwjzkbz82xqdiylhwapxb-qpdfview-0.4.16/lib/qpdfview/libqpdfview_pdf.so
gzipping man pages under /nix/store/r02kk9n7gv4qwjzkbz82xqdiylhwapxb-qpdfview-0.4.16/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r02kk9n7gv4qwjzkbz82xqdiylhwapxb-qpdfview-0.4.16/lib  /nix/store/r02kk9n7gv4qwjzkbz82xqdiylhwapxb-qpdfview-0.4.16/bin
patching script interpreter paths in /nix/store/r02kk9n7gv4qwjzkbz82xqdiylhwapxb-qpdfview-0.4.16
checking for references to /build in /nix/store/r02kk9n7gv4qwjzkbz82xqdiylhwapxb-qpdfview-0.4.16...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/r02kk9n7gv4qwjzkbz82xqdiylhwapxb-qpdfview-0.4.16
```
