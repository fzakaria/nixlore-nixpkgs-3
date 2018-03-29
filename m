From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyx: 2.2.3 -> 2.3.0
Date: Thu, 29 Mar 2018 22:20:33 +0000
Message-ID: <38073.c377390140@nixpkgs.nixlore.dev>
In-Reply-To: <38073@nixpkgs.nixlore.dev>
References: <38073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38073#issuecomment-377390140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38073&attempt_id=c692c511-701e-43d1-a98d-0931e36183e2)

Attempted: lyx

Partial log (click to expand)
```
/nix/store/gc6v1vj6f96w19zz19fkqhmk97nm52f1-lyx-2.3.0/share/lyx/scripts/listerrors: interpreter directive changed from "/usr/bin/env python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
/nix/store/gc6v1vj6f96w19zz19fkqhmk97nm52f1-lyx-2.3.0/share/lyx/scripts/gnuplot2pdf.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
/nix/store/gc6v1vj6f96w19zz19fkqhmk97nm52f1-lyx-2.3.0/share/lyx/scripts/svg2pstex.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
/nix/store/gc6v1vj6f96w19zz19fkqhmk97nm52f1-lyx-2.3.0/share/lyx/scripts/svg2pdftex.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
/nix/store/gc6v1vj6f96w19zz19fkqhmk97nm52f1-lyx-2.3.0/share/lyx/configure.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
/nix/store/gc6v1vj6f96w19zz19fkqhmk97nm52f1-lyx-2.3.0/share/lyx/lyx2lyx/lyx2lyx: interpreter directive changed from " /usr/bin/env python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
checking for references to /build in /nix/store/gc6v1vj6f96w19zz19fkqhmk97nm52f1-lyx-2.3.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/gc6v1vj6f96w19zz19fkqhmk97nm52f1-lyx-2.3.0
```
