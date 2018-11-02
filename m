From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: 1.7.1 -> 1.7.3
Date: Fri, 02 Nov 2018 20:51:47 +0000
Message-ID: <49654.c435505424@nixpkgs.nixlore.dev>
In-Reply-To: <49654@nixpkgs.nixlore.dev>
References: <49654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49654#issuecomment-435505424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49654&attempt_id=16161851-a325-4376-be46-93d1cb1446f9)

Attempted: rivet, fastnlo

Partial log (click to expand)
```
/nix/store/xmavdsz6d52kxxrq9czrlszfsrnkwyvk-rivet-2.6.1/bin/.rivet-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/xmavdsz6d52kxxrq9czrlszfsrnkwyvk-rivet-2.6.1/bin/.rivet-cmphistos-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/xmavdsz6d52kxxrq9czrlszfsrnkwyvk-rivet-2.6.1/bin/.rivet-findid-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/xmavdsz6d52kxxrq9czrlszfsrnkwyvk-rivet-2.6.1/bin/.rivet-config-wrapped: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/xmavdsz6d52kxxrq9czrlszfsrnkwyvk-rivet-2.6.1/bin/.make-pgfplots-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/xmavdsz6d52kxxrq9czrlszfsrnkwyvk-rivet-2.6.1/bin/.make-plots-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/xmavdsz6d52kxxrq9czrlszfsrnkwyvk-rivet-2.6.1/bin/.rivet-mkanalysis-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
checking for references to /build in /nix/store/xmavdsz6d52kxxrq9czrlszfsrnkwyvk-rivet-2.6.1...
/nix/store/xmavdsz6d52kxxrq9czrlszfsrnkwyvk-rivet-2.6.1
/nix/store/m8iw8sk26c3ibh6anang3mhp922fq0bb-fastnlo_toolkit-2.3.1pre-2402
```
