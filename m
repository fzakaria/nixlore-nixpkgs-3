From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pelican tests fail
Date: Mon, 11 May 2020 13:43:15 +0000
Message-ID: <83513.c626710114@nixpkgs.nixlore.dev>
In-Reply-To: <83513@nixpkgs.nixlore.dev>
References: <83513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83513#issuecomment-626710114
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A slight improvement would be to get the patch via `fetchpatch` like in https://github.com/NixOS/nixpkgs/blob/df81d9a41c94792e02527dc9fa105153155f2e7c/pkgs/applications/office/scribus/unstable.nix#L46

But already a big thanks for tracking this down. ;)
