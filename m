From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 11.2.0 -> 11.3.0
Date: Sat, 22 Sep 2018 16:43:14 +0000
Message-ID: <47167.c423756930@nixpkgs.nixlore.dev>
In-Reply-To: <47167@nixpkgs.nixlore.dev>
References: <47167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47167#issuecomment-423756930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47167&attempt_id=484cf833-4584-4875-9d54-eadcba9aed18)

Attempted: gitlab-runner

Partial log (click to expand)
```
shrinking /nix/store/1iwb2r8i8gam0zs6zp3piafq1i7zd3qz-gitlab-runner-11.3.0-bin/bin/gitlab-runner-helper
shrinking /nix/store/1iwb2r8i8gam0zs6zp3piafq1i7zd3qz-gitlab-runner-11.3.0-bin/bin/pull-images-for-tests
shrinking /nix/store/1iwb2r8i8gam0zs6zp3piafq1i7zd3qz-gitlab-runner-11.3.0-bin/bin/gitlab-runner
shrinking /nix/store/1iwb2r8i8gam0zs6zp3piafq1i7zd3qz-gitlab-runner-11.3.0-bin/bin/scripts
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1iwb2r8i8gam0zs6zp3piafq1i7zd3qz-gitlab-runner-11.3.0-bin/bin
patching script interpreter paths in /nix/store/1iwb2r8i8gam0zs6zp3piafq1i7zd3qz-gitlab-runner-11.3.0-bin
checking for references to /build in /nix/store/1iwb2r8i8gam0zs6zp3piafq1i7zd3qz-gitlab-runner-11.3.0-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/1iwb2r8i8gam0zs6zp3piafq1i7zd3qz-gitlab-runner-11.3.0-bin
```
