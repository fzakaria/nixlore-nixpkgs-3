From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.nevergrad: init at 0.3.2
Date: Mon, 30 Mar 2020 13:07:00 +0000
Message-ID: <80424.c605987286@nixpkgs.nixlore.dev>
In-Reply-To: <80424@nixpkgs.nixlore.dev>
References: <80424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80424#issuecomment-605987286
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have the same problem with `nix-review` but I can't reproduce the problem "manually" in a `nix-shell`.

I usually try to build it with e.g. ``nix-build -A python37Packages.nevergrad``. That usually works for me. I've never had luck running the python phases manually from ``nix-shell``.
