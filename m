From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement graphicsmagick-imagemagick-compat
Date: Sat, 28 Apr 2018 05:50:08 +0000
Message-ID: <39130.c385143152@nixpkgs.nixlore.dev>
In-Reply-To: <39130@nixpkgs.nixlore.dev>
References: <39130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39130#issuecomment-385143152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39130&attempt_id=ff713235-71ae-48fb-a227-b968199eef20)

Attempted: graphicsmagick-imagemagick-compat, rivet

Partial log (click to expand)
```
/nix/store/k1jdsq0aprlblhfqhn7hqqswpdjcih8q-rivet-2.6.0/bin/.rivet-mkanalysis-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python"
/nix/store/k1jdsq0aprlblhfqhn7hqqswpdjcih8q-rivet-2.6.0/bin/.rivet-findid-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python"
/nix/store/k1jdsq0aprlblhfqhn7hqqswpdjcih8q-rivet-2.6.0/bin/.rivet-config-wrapped: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/k1jdsq0aprlblhfqhn7hqqswpdjcih8q-rivet-2.6.0/bin/.rivet-cmphistos-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python"
/nix/store/k1jdsq0aprlblhfqhn7hqqswpdjcih8q-rivet-2.6.0/bin/.rivet-buildplugin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/k1jdsq0aprlblhfqhn7hqqswpdjcih8q-rivet-2.6.0/bin/.rivet-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python"
/nix/store/k1jdsq0aprlblhfqhn7hqqswpdjcih8q-rivet-2.6.0/bin/.make-plots-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python"
checking for references to /build in /nix/store/k1jdsq0aprlblhfqhn7hqqswpdjcih8q-rivet-2.6.0...
/nix/store/m5wc9b1mhy302s7bg72ch7k79jrbd8s6-graphicsmagick-imagemagick-compat-1.3.28
/nix/store/k1jdsq0aprlblhfqhn7hqqswpdjcih8q-rivet-2.6.0
```
