From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporary directory for `$HOME` is required for stack to compile
Date: Thu, 25 Jun 2015 08:56:20 +0000
Message-ID: <8497.c115169975@nixpkgs.nixlore.dev>
In-Reply-To: <8497@nixpkgs.nixlore.dev>
References: <8497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8497#issuecomment-115169975
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you'll read the first line of the file you've edited, then you'll find that this patch is not going to have any lasting effects.

Instead, the proper way to apply this patch is the same approach as https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-common.nix#L855.
