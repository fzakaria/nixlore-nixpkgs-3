From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: reuse individual fonts
Date: Sat, 02 May 2020 08:54:21 +0000
Message-ID: <86459.c622900821@nixpkgs.nixlore.dev>
In-Reply-To: <86459@nixpkgs.nixlore.dev>
References: <86459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86459#issuecomment-622900821
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another option would be to add those to top-level in all-packages.nix. I noticed that there already is terminus-nerdfont and inconsolata-nerdfont.

Oh no please don't do that! These were temporary "fixes" (kept for backwards compatibility) to the problem that nerdfonts were much more annoying to install before https://github.com/NixOS/nixpkgs/pull/84858 . Thanks to you that change is taken once step further :).
