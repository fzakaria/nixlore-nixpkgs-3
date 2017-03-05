From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Developing golang in nix. Advise needed
Date: Sun, 05 Mar 2017 22:24:31 +0000
Message-ID: <13670.c284268262@nixpkgs.nixlore.dev>
In-Reply-To: <13670@nixpkgs.nixlore.dev>
References: <13670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13670#issuecomment-284268262
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/NixOS/nixpkgs/blob/9788dded2f05a51ecd60023c770c9dae857560d2/pkgs/development/go-modules/generic/default.nix#L190-L198 `buildGoPackage` is usable in `nix-shell` by default.
Do we need something more?
