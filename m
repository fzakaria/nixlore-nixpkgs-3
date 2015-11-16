From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable haddock from hnn
Date: Mon, 16 Nov 2015 15:38:29 +0000
Message-ID: <10128.c157071561@nixpkgs.nixlore.dev>
In-Reply-To: <10128@nixpkgs.nixlore.dev>
References: <10128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10128#issuecomment-157071561
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hackage-packages.nix` should not be edited manually. Note that the file auto-generated. Instead, please add an override to `pkgs/development/haskell-modules/configuration-common.nix`. Also, please make sure to report this issue upstream so that it's fixed in new versions!
