From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-info: apply SC1117 suggested fix
Date: Wed, 20 Dec 2017 00:33:13 +0000
Message-ID: <32857.c352929079@nixpkgs.nixlore.dev>
In-Reply-To: <32857@nixpkgs.nixlore.dev>
References: <32857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32857#issuecomment-352929079
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then this has not affected the channel, see: https://github.com/nixos/nixpkgs/blob/2e001620d52ddbaa41fcd5ab8dfb5e36d204ea1c/pkgs/tools/nix/info/default.nix#L2

I didn't think that `nix-info` derivation used shellcheck, so I was wrong in my first comment anyway.
