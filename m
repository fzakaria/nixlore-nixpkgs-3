From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.capstone: 3.0.4 -> 3.0.5
Date: Tue, 16 Jul 2019 18:30:53 +0000
Message-ID: <64930.c511933483@nixpkgs.nixlore.dev>
In-Reply-To: <64930@nixpkgs.nixlore.dev>
References: <64930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64930#issuecomment-511933483
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `ropper` is the one failing to build for me.
But that's already the case for [the latest change in `ropper`](https://github.com/NixOS/nixpkgs/commit/0b49618cdf65abb733db9a125c1490bb0f90d760#diff-38e2ebd169671aff4c039d2ed93f8545)...

@artemist @FRidh: Shouldn't the [`ropper` declaration](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/ropper/default.nix) specify a build dependency on `pathlib`?
