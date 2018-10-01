From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner-v1: remove v1 package
Date: Mon, 01 Oct 2018 21:35:58 +0000
Message-ID: <47624.c426071421@nixpkgs.nixlore.dev>
In-Reply-To: <47624@nixpkgs.nixlore.dev>
References: <47624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47624#issuecomment-426071421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47624&attempt_id=b01144bb-3dcc-443c-b9ae-a2c875f9e1e0)

Attempted: gitlab-runner

Partial log (click to expand)
```
shrinking /nix/store/myl869rk3h0vbk7sl60da64vm5lzn4f0-gitlab-runner-11.3.1-bin/bin/pull-images-for-tests
shrinking /nix/store/myl869rk3h0vbk7sl60da64vm5lzn4f0-gitlab-runner-11.3.1-bin/bin/gitlab-runner
shrinking /nix/store/myl869rk3h0vbk7sl60da64vm5lzn4f0-gitlab-runner-11.3.1-bin/bin/gitlab-runner-helper
shrinking /nix/store/myl869rk3h0vbk7sl60da64vm5lzn4f0-gitlab-runner-11.3.1-bin/bin/scripts
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/myl869rk3h0vbk7sl60da64vm5lzn4f0-gitlab-runner-11.3.1-bin/bin
patching script interpreter paths in /nix/store/myl869rk3h0vbk7sl60da64vm5lzn4f0-gitlab-runner-11.3.1-bin
checking for references to /build in /nix/store/myl869rk3h0vbk7sl60da64vm5lzn4f0-gitlab-runner-11.3.1-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/myl869rk3h0vbk7sl60da64vm5lzn4f0-gitlab-runner-11.3.1-bin
```
