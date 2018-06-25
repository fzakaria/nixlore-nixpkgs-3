From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul-alerts: 0.3.3 -> 0.5.0
Date: Mon, 25 Jun 2018 06:51:27 +0000
Message-ID: <42542.c399849979@nixpkgs.nixlore.dev>
In-Reply-To: <42542@nixpkgs.nixlore.dev>
References: <42542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42542#issuecomment-399849979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42542&attempt_id=44addf18-5539-4132-beb5-9ef6ea5252e4)

Attempted: consul-alerts

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/2giyc53xk02vl73ry0asgfrgyjsl9l77-consul-alerts-0.5.0-bin/bin
patching script interpreter paths in /nix/store/2giyc53xk02vl73ry0asgfrgyjsl9l77-consul-alerts-0.5.0-bin
checking for references to /build in /nix/store/2giyc53xk02vl73ry0asgfrgyjsl9l77-consul-alerts-0.5.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/g4lahrqjqgh312zmdn324lgmj7g1jy1r-consul-alerts-0.5.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g4lahrqjqgh312zmdn324lgmj7g1jy1r-consul-alerts-0.5.0
/nix/store/g4lahrqjqgh312zmdn324lgmj7g1jy1r-consul-alerts-0.5.0/share/go/src/github.com/AcalephStorage/consul-alerts/.buildkite: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/g4lahrqjqgh312zmdn324lgmj7g1jy1r-consul-alerts-0.5.0/share/go/src/github.com/AcalephStorage/consul-alerts/.buildkite-release: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/g4lahrqjqgh312zmdn324lgmj7g1jy1r-consul-alerts-0.5.0...
/nix/store/2giyc53xk02vl73ry0asgfrgyjsl9l77-consul-alerts-0.5.0-bin
```
