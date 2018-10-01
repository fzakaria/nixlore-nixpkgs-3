From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 11.3.0 -> 11.3.1
Date: Mon, 01 Oct 2018 20:30:37 +0000
Message-ID: <47623.c426051852@nixpkgs.nixlore.dev>
In-Reply-To: <47623@nixpkgs.nixlore.dev>
References: <47623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47623#issuecomment-426051852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47623&attempt_id=3a1c38c9-f1c7-43a7-914a-7f91fb929c60)

Attempted: gitlab-runner

Partial log (click to expand)
```
shrinking /nix/store/h0b0ln4pqf2zxfwsp2ijd0yd32g0h8gb-gitlab-runner-11.3.1-bin/bin/gitlab-runner
shrinking /nix/store/h0b0ln4pqf2zxfwsp2ijd0yd32g0h8gb-gitlab-runner-11.3.1-bin/bin/pull-images-for-tests
shrinking /nix/store/h0b0ln4pqf2zxfwsp2ijd0yd32g0h8gb-gitlab-runner-11.3.1-bin/bin/gitlab-runner-helper
shrinking /nix/store/h0b0ln4pqf2zxfwsp2ijd0yd32g0h8gb-gitlab-runner-11.3.1-bin/bin/scripts
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h0b0ln4pqf2zxfwsp2ijd0yd32g0h8gb-gitlab-runner-11.3.1-bin/bin
patching script interpreter paths in /nix/store/h0b0ln4pqf2zxfwsp2ijd0yd32g0h8gb-gitlab-runner-11.3.1-bin
checking for references to /build in /nix/store/h0b0ln4pqf2zxfwsp2ijd0yd32g0h8gb-gitlab-runner-11.3.1-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/h0b0ln4pqf2zxfwsp2ijd0yd32g0h8gb-gitlab-runner-11.3.1-bin
```
