From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kmsxx: fix build
Date: Mon, 02 Apr 2018 11:10:22 +0000
Message-ID: <38147.c377908658@nixpkgs.nixlore.dev>
In-Reply-To: <38147@nixpkgs.nixlore.dev>
References: <38147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38147#issuecomment-377908658
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out you can override gcc from `top-level/python-packages.nix`, although `overrideCC` isn't defined in that context.
