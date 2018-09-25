From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild does not install the lastes version of a package
Date: Tue, 25 Sep 2018 11:48:12 +0000
Message-ID: <47215.c424311420@nixpkgs.nixlore.dev>
In-Reply-To: <47215@nixpkgs.nixlore.dev>
References: <47215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47215#issuecomment-424311420
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, you wrote
> Run sudo nix-env -i plasma-workspace and see it update from 5.13.0 to 5.13.5

If it printed something like that, you had 5.13.0 installed by `sudo nix-env -i` &ndash; otherwise it wouldn't mention 5.13.0 at all.
