From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyx: 2.2.3 -> 2.3.0
Date: Thu, 29 Mar 2018 21:30:59 +0000
Message-ID: <38073.c377378617@nixpkgs.nixlore.dev>
In-Reply-To: <38073@nixpkgs.nixlore.dev>
References: <38073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38073#issuecomment-377378617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38073&attempt_id=ad47ba1a-1b68-4808-8c74-328874bf2e02)

Attempted: lyx

Partial log (click to expand)
```
/nix/store/p9561m3hhl936qh6wc3zhaypz9axywar-lyx-2.3.0/share/lyx/lyx2lyx/lyx2lyx: interpreter directive changed from " /usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/p9561m3hhl936qh6wc3zhaypz9axywar-lyx-2.3.0/share/lyx/configure.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/p9561m3hhl936qh6wc3zhaypz9axywar-lyx-2.3.0/share/lyx/scripts/svg2pdftex.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/p9561m3hhl936qh6wc3zhaypz9axywar-lyx-2.3.0/share/lyx/scripts/svg2pstex.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/p9561m3hhl936qh6wc3zhaypz9axywar-lyx-2.3.0/share/lyx/scripts/gnuplot2pdf.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/p9561m3hhl936qh6wc3zhaypz9axywar-lyx-2.3.0/share/lyx/scripts/listerrors: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
checking for references to /build in /nix/store/p9561m3hhl936qh6wc3zhaypz9axywar-lyx-2.3.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/p9561m3hhl936qh6wc3zhaypz9axywar-lyx-2.3.0
```
