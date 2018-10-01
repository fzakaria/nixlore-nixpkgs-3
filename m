From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala: 2.12.6 -> 2.12.7
Date: Mon, 01 Oct 2018 00:26:11 +0000
Message-ID: <47571.c425763668@nixpkgs.nixlore.dev>
In-Reply-To: <47571@nixpkgs.nixlore.dev>
References: <47571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47571#issuecomment-425763668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47571&attempt_id=a8e0ce7f-1680-41ab-ae7f-0d10da610004)

Attempted: scala

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4s0jmg3603n8nv1v7jdpfckz49mrvasn-scala-2.12.7/lib  /nix/store/4s0jmg3603n8nv1v7jdpfckz49mrvasn-scala-2.12.7/bin
patching script interpreter paths in /nix/store/4s0jmg3603n8nv1v7jdpfckz49mrvasn-scala-2.12.7
/nix/store/4s0jmg3603n8nv1v7jdpfckz49mrvasn-scala-2.12.7/bin/.scala-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/4s0jmg3603n8nv1v7jdpfckz49mrvasn-scala-2.12.7/bin/.scaladoc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/4s0jmg3603n8nv1v7jdpfckz49mrvasn-scala-2.12.7/bin/.scalac-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/4s0jmg3603n8nv1v7jdpfckz49mrvasn-scala-2.12.7/bin/.fsc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/4s0jmg3603n8nv1v7jdpfckz49mrvasn-scala-2.12.7/bin/.scalap-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/4s0jmg3603n8nv1v7jdpfckz49mrvasn-scala-2.12.7...
/nix/store/4s0jmg3603n8nv1v7jdpfckz49mrvasn-scala-2.12.7
```
