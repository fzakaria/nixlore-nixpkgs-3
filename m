From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeFrameworks: 5.37 -> 5.38
Date: Wed, 13 Sep 2017 13:57:17 +0000
Message-ID: <29277.c329175975@nixpkgs.nixlore.dev>
In-Reply-To: <29277@nixpkgs.nixlore.dev>
References: <29277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29277#issuecomment-329175975
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no Frameworks-specific test, but the Plasma tests should exercise the important parts:
```
nix-build nixos/release-combined.nix -A nixos.tests.plasma5.x86_64-linux
```
