From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune: 1.4.0 -> 1.5.0
Date: Wed, 07 Nov 2018 19:01:12 +0000
Message-ID: <49848.c436739163@nixpkgs.nixlore.dev>
In-Reply-To: <49848@nixpkgs.nixlore.dev>
References: <49848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49848#issuecomment-436739163
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reverted the `runhook {preInstall,postInstall}` because it breaks [reason](https://github.com/nixos/nixpkgs/blob/6236d544146d8d447b688bdc8b3aa97afb3f20cc/pkgs/development/compilers/reason/default.nix#L27)
