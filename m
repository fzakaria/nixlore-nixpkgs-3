From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytorch-lightning: init at 0.5.3.2
Date: Fri, 10 Jan 2020 18:33:04 +0000
Message-ID: <77155.r341344845@nixpkgs.nixlore.dev>
In-Reply-To: <77155@nixpkgs.nixlore.dev>
References: <77155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77155#pullrequestreview-341344845
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise LGTM

failures are from python38Packages.torch
```
[6 built (1 failed), 3 copied (9.1 MiB), 3.6 MiB DL]
error: build of '/nix/store/43mvmb2wnaqii07q1aqyz47jhxha43a4-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77155
2 package failed to build:
python38Packages.pytorch-lightning python38Packages.test-tube

2 package built:
python37Packages.pytorch-lightning python37Packages.test-tube
```
