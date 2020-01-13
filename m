From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages causes nix-shell to be impure
Date: Mon, 13 Jan 2020 11:44:16 +0000
Message-ID: <77579.c573624807@nixpkgs.nixlore.dev>
In-Reply-To: <77579@nixpkgs.nixlore.dev>
References: <77579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77579#issuecomment-573624807
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intentional and documented behavior to (partially) support development mode. I don't know what it is you wanted to do here, but if you just want to *use* packages from Nixpkgs, don't use `nix-shell` but use `nix run`.
