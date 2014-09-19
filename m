From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] New Haskell package: tasty-program
Date: Fri, 19 Sep 2014 10:20:23 +0000
Message-ID: <4163.c56160345@nixpkgs.nixlore.dev>
In-Reply-To: <4163@nixpkgs.nixlore.dev>
References: <4163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4163#issuecomment-56160345
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package must be registered in `pkgs/top-level/haskell-packages.nix`, too, otherwise Nix won't know it exists.
