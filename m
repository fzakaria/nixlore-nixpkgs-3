From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyremctl: rename from remctl
Date: Mon, 28 Dec 2026 10:00:27 +0000
Message-ID: <608362.rc5072601903@nixpkgs.nixlore.dev>
In-Reply-To: <608362.rc5072141321@nixpkgs.nixlore.dev>
References: <608362@nixpkgs.nixlore.dev> <608362.rc5072141321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608362#discussion_r5072601903
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyremctl/default.nix b/pkgs/development/python-modules/pyremctl/default.nix

It would be roughly 30 lines of setup code, including declaring config files like `krb5.conf` and `kdc.conf`. But I'm not sure if it's worth maintaining. I've explicitly disabled for now.
