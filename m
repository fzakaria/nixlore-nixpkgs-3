From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: 1.7.1 -> 1.7.3
Date: Fri, 02 Nov 2018 20:28:32 +0000
Message-ID: <49654.c435499271@nixpkgs.nixlore.dev>
In-Reply-To: <49654@nixpkgs.nixlore.dev>
References: <49654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49654#issuecomment-435499271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49654&attempt_id=3f426413-8e73-4c87-9da7-a875d782e7d9)

Attempted: rivet, fastnlo

Partial log (click to expand)
```
/nix/store/808421xphrsnz3kj69pndpkl6zydv0fs-rivet-2.6.1/bin/.rivet-buildplugin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/808421xphrsnz3kj69pndpkl6zydv0fs-rivet-2.6.1/bin/.rivet-cmphistos-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python"
/nix/store/808421xphrsnz3kj69pndpkl6zydv0fs-rivet-2.6.1/bin/.rivet-config-wrapped: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/808421xphrsnz3kj69pndpkl6zydv0fs-rivet-2.6.1/bin/.rivet-findid-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python"
/nix/store/808421xphrsnz3kj69pndpkl6zydv0fs-rivet-2.6.1/bin/.rivet-mkanalysis-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python"
/nix/store/808421xphrsnz3kj69pndpkl6zydv0fs-rivet-2.6.1/bin/.rivet-mkhtml-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python"
/nix/store/808421xphrsnz3kj69pndpkl6zydv0fs-rivet-2.6.1/bin/.rivet-which-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python"
/nix/store/808421xphrsnz3kj69pndpkl6zydv0fs-rivet-2.6.1/bin/.rivet-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python"
/nix/store/808421xphrsnz3kj69pndpkl6zydv0fs-rivet-2.6.1
/nix/store/w9ar0zp6yxrs2vwyn42873jdz5jig14i-fastnlo_toolkit-2.3.1pre-2402
```
