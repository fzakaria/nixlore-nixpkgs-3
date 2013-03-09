From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env ignores NIX_PATH and -I
Date: Sat, 09 Mar 2013 00:20:55 +0000
Message-ID: <352.c14653786@nixpkgs.nixlore.dev>
In-Reply-To: <352@nixpkgs.nixlore.dev>
References: <352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352#issuecomment-14653786
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-I simply means: Prepend this to the nix search path. So if you do nix-env -f "<nixpkgs>", -I will be in affect, or if your expressions in .nix-defexpr reference <nixpkgs>, then -I will again take effect.

In general this issue is more nix than nixpkgs, so I'll close this, but feel free to reopen in the nix repo if you still have an issue.
