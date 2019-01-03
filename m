From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.wl-pprint-extras missing dependence
Date: Thu, 03 Jan 2019 16:23:15 +0000
Message-ID: <53119.c451195086@nixpkgs.nixlore.dev>
In-Reply-To: <53119@nixpkgs.nixlore.dev>
References: <53119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53119#issuecomment-451195086
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can work around this for now with `nix-build -E 'with import <nixpkgs> {}; pkgs.haskell.lib.doJailbreak (pkgs.haskellPackages.wl-pprint-extras)'`
