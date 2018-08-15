From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivet: 2.7.0 -> 2.7.1
Date: Wed, 15 Aug 2018 14:17:53 +0000
Message-ID: <45044.c413211817@nixpkgs.nixlore.dev>
In-Reply-To: <45044@nixpkgs.nixlore.dev>
References: <45044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45044#issuecomment-413211817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45044&attempt_id=d7f8b0dc-6964-460c-bd6d-75650107cb69)

Attempted: rivet, yoda

Partial log (click to expand)
```
/nix/store/fw525ry8dmcmgdv221n8qa3lgxlfqn5s-rivet-2.6.1/bin/.rivet-findid-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9gfk6klv3zajmibdsvn4yhz20z6vg5gw-python-2.7.15/bin/python"
/nix/store/fw525ry8dmcmgdv221n8qa3lgxlfqn5s-rivet-2.6.1/bin/.rivet-config-wrapped: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
/nix/store/fw525ry8dmcmgdv221n8qa3lgxlfqn5s-rivet-2.6.1/bin/.rivet-cmphistos-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9gfk6klv3zajmibdsvn4yhz20z6vg5gw-python-2.7.15/bin/python"
/nix/store/fw525ry8dmcmgdv221n8qa3lgxlfqn5s-rivet-2.6.1/bin/.rivet-buildplugin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
/nix/store/fw525ry8dmcmgdv221n8qa3lgxlfqn5s-rivet-2.6.1/bin/.rivet-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9gfk6klv3zajmibdsvn4yhz20z6vg5gw-python-2.7.15/bin/python"
/nix/store/fw525ry8dmcmgdv221n8qa3lgxlfqn5s-rivet-2.6.1/bin/.make-plots-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9gfk6klv3zajmibdsvn4yhz20z6vg5gw-python-2.7.15/bin/python"
/nix/store/fw525ry8dmcmgdv221n8qa3lgxlfqn5s-rivet-2.6.1/bin/.make-pgfplots-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9gfk6klv3zajmibdsvn4yhz20z6vg5gw-python-2.7.15/bin/python"
checking for references to /build in /nix/store/fw525ry8dmcmgdv221n8qa3lgxlfqn5s-rivet-2.6.1...
/nix/store/fw525ry8dmcmgdv221n8qa3lgxlfqn5s-rivet-2.6.1
/nix/store/6nxz281qwxcm1y52n12yc3py4rm3p365-yoda-1.7.1
```
