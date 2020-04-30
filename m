From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Thu, 30 Apr 2020 12:37:39 +0000
Message-ID: <82342.c621806895@nixpkgs.nixlore.dev>
In-Reply-To: <82342@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#issuecomment-621806895
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As another data point, [I think](https://salsa.debian.org/rust-team/debcargo/-/blob/cf36bbc8c895211c56a85014778f59fa0218ba0e/src/debian/control.rs#L113) Debian doesn't toggle `--release` when testing (warning: not particularly familiar with Cargo).
