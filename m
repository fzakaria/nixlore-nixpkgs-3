From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: language-puppet-1.2 Hydra build request
Date: Fri, 19 Aug 2016 08:42:58 +0000
Message-ID: <14929.c240962274@nixpkgs.nixlore.dev>
In-Reply-To: <14929@nixpkgs.nixlore.dev>
References: <14929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14929#issuecomment-240962274
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`language-puppet` builds are disabled in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml` because these builds used to fail. If that issue has been fixed, then we can remove the package from the "dont-distribute-packages" section  in that file.
