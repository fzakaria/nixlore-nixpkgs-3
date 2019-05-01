From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [wip] Bump most apple-source-releases to macOS 10.14.1
Date: Wed, 01 May 2019 21:14:05 +0000
Message-ID: <60439.c488430727@nixpkgs.nixlore.dev>
In-Reply-To: <60439@nixpkgs.nixlore.dev>
References: <60439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60439#issuecomment-488430727
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Being stuck on 10.10 for so long with the unavailability of CF was definitively becoming painful. The stdenv is pretty complex because we have to deal with impurities that are out of control of nix as well as the fact that we want binaries to be backwards compatible with (some) previous releases.
