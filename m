From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make netrc actually useful
Date: Thu, 02 Nov 2023 09:49:38 +0000
Message-ID: <41000.c1790399965@nixpkgs.nixlore.dev>
In-Reply-To: <41000@nixpkgs.nixlore.dev>
References: <41000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41000#issuecomment-1790399965
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the access-tokens mentioned in [the configuration file docs](https://nixos.org/manual/nix/stable/command-ref/conf-file.html) somewhat related to this?

I tried to use this for using `builtins.fetchurl` on gitlab URLs with a personal access token and this did not work for me. Which is really unfortunate.
