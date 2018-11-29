From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [18.09] Gitlab 11.5.0
Date: Thu, 29 Nov 2018 20:29:36 +0000
Message-ID: <51072.c442981955@nixpkgs.nixlore.dev>
In-Reply-To: <51072@nixpkgs.nixlore.dev>
References: <51072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51072#issuecomment-442981955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51072&attempt_id=9856f5b6-e541-4738-99a4-26f544176353)

Attempted: gitlab-runner

Partial log (click to expand)
```
shrinking /nix/store/k300hr1g9xhzndrra3r4hkzhk2b85r8g-gitlab-runner-11.5.0-bin/bin/pull-images-for-tests
shrinking /nix/store/k300hr1g9xhzndrra3r4hkzhk2b85r8g-gitlab-runner-11.5.0-bin/bin/gitlab-runner
shrinking /nix/store/k300hr1g9xhzndrra3r4hkzhk2b85r8g-gitlab-runner-11.5.0-bin/bin/gitlab-runner-helper
shrinking /nix/store/k300hr1g9xhzndrra3r4hkzhk2b85r8g-gitlab-runner-11.5.0-bin/bin/scripts
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k300hr1g9xhzndrra3r4hkzhk2b85r8g-gitlab-runner-11.5.0-bin/bin
patching script interpreter paths in /nix/store/k300hr1g9xhzndrra3r4hkzhk2b85r8g-gitlab-runner-11.5.0-bin
checking for references to /build in /nix/store/k300hr1g9xhzndrra3r4hkzhk2b85r8g-gitlab-runner-11.5.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/k300hr1g9xhzndrra3r4hkzhk2b85r8g-gitlab-runner-11.5.0-bin
```
