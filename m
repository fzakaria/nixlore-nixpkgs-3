From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azcopy: 10.0.1 -> 10.3.2
Date: Sun, 24 Nov 2019 11:06:01 +0000
Message-ID: <73613.c557878115@nixpkgs.nixlore.dev>
In-Reply-To: <73613@nixpkgs.nixlore.dev>
References: <73613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73613#issuecomment-557878115
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears there's precedent with another package for using the 1.12 builder. I don't really understand it, but it unblocks upgrading the build. Should be good to go.
(ref: https://github.com/NixOS/nixpkgs/blob/78cb116272f85e691df648b7f117a4064b04ab4e/pkgs/top-level/all-packages.nix#L2617)
