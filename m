From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install worked rails for nixos with ruby-1.9 from nixpkgs
Date: Mon, 03 Sep 2012 16:02:08 +0000
Message-ID: <120.c8241951@nixpkgs.nixlore.dev>
In-Reply-To: <120@nixpkgs.nixlore.dev>
References: <120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120#issuecomment-8241951
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a few gems (including rails) packaged through nixpkgs. nix-env -i ruby-rails-3.2.6 should work (default ruby is 1.9)
