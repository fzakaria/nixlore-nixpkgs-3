From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpdfview: port to qt5
Date: Mon, 23 Apr 2018 18:12:47 +0000
Message-ID: <37986.c383671089@nixpkgs.nixlore.dev>
In-Reply-To: <37986@nixpkgs.nixlore.dev>
References: <37986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37986#issuecomment-383671089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37986&attempt_id=75e89205-2814-4dd7-89ce-6e93144359d2)

Attempted: qpdfview

Partial log (click to expand)
```
shrinking /nix/store/6dhk4ch4j88kffq8n3bmpklqnp7j96wx-qpdfview-0.4.16/lib/qpdfview/libqpdfview_pdf.so
gzipping man pages under /nix/store/6dhk4ch4j88kffq8n3bmpklqnp7j96wx-qpdfview-0.4.16/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6dhk4ch4j88kffq8n3bmpklqnp7j96wx-qpdfview-0.4.16/lib  /nix/store/6dhk4ch4j88kffq8n3bmpklqnp7j96wx-qpdfview-0.4.16/bin
patching script interpreter paths in /nix/store/6dhk4ch4j88kffq8n3bmpklqnp7j96wx-qpdfview-0.4.16
checking for references to /build in /nix/store/6dhk4ch4j88kffq8n3bmpklqnp7j96wx-qpdfview-0.4.16...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/6dhk4ch4j88kffq8n3bmpklqnp7j96wx-qpdfview-0.4.16
```
