From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 11.2.0 -> 11.3.0
Date: Sat, 22 Sep 2018 16:35:24 +0000
Message-ID: <47167.c423756447@nixpkgs.nixlore.dev>
In-Reply-To: <47167@nixpkgs.nixlore.dev>
References: <47167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47167#issuecomment-423756447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47167&attempt_id=16cf152b-5a13-4db1-a7e1-ecac791a5173)

Attempted: gitlab-runner

Partial log (click to expand)
```
shrinking /nix/store/gfhp70zlgp2knsy7anvvxnmc83b1ib7z-gitlab-runner-11.3.0-bin/bin/gitlab-runner
shrinking /nix/store/gfhp70zlgp2knsy7anvvxnmc83b1ib7z-gitlab-runner-11.3.0-bin/bin/pull-images-for-tests
shrinking /nix/store/gfhp70zlgp2knsy7anvvxnmc83b1ib7z-gitlab-runner-11.3.0-bin/bin/gitlab-runner-helper
shrinking /nix/store/gfhp70zlgp2knsy7anvvxnmc83b1ib7z-gitlab-runner-11.3.0-bin/bin/scripts
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gfhp70zlgp2knsy7anvvxnmc83b1ib7z-gitlab-runner-11.3.0-bin/bin
patching script interpreter paths in /nix/store/gfhp70zlgp2knsy7anvvxnmc83b1ib7z-gitlab-runner-11.3.0-bin
checking for references to /build in /nix/store/gfhp70zlgp2knsy7anvvxnmc83b1ib7z-gitlab-runner-11.3.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/gfhp70zlgp2knsy7anvvxnmc83b1ib7z-gitlab-runner-11.3.0-bin
```
