From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Tue, 12 Feb 2019 02:57:38 +0000
Message-ID: <17126.c462595358@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-462595358
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a rational for disallowing by default unfree software. The issue is about discoverability where there is clearly room for improvement. Heck even for free software nix search won't return all results (like in haskellPackagesetc) `nix search haskellPackages.greenclip` or `nix search greenclip` returns nothing while the program is in nixpkgs.
