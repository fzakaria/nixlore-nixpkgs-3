From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Speed up `nix-env -i`
Date: Sat, 28 Feb 2015 08:16:47 +0000
Message-ID: <6594.c76516711@nixpkgs.nixlore.dev>
In-Reply-To: <6594@nixpkgs.nixlore.dev>
References: <6594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6594#issuecomment-76516711
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue I encountered in my setup, was that `nix-env -i virtualbox` installed `nixos.pkgs.virtualboxUnstable` instead of `nixos.pkgs.virtualbox`. So now I definitly do not understand how `nix-env -i` works

@wmertens ok, I'll reopen in Nix (https://github.com/NixOS/nix/issues/485)
