From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE not showing any window borders in 18.03
Date: Mon, 23 Apr 2018 21:47:15 +0000
Message-ID: <38870.c383733823@nixpkgs.nixlore.dev>
In-Reply-To: <38870@nixpkgs.nixlore.dev>
References: <38870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38870#issuecomment-383733823
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>NixOS doesn't seem to have lspci

`nix-shell -p pciutils --run lspci` or `nix-env -f '<nixpkgs>' -iA pciutils` then try again.
