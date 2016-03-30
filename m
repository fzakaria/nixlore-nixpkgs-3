From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Wed, 30 Mar 2016 18:57:55 +0000
Message-ID: <10851.c203581610@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-203581610
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`foldl` in other language, but not without tail recursion.
https://github.com/NixOS/nixpkgs/blob/master/lib/lists.nix#L52

Good call for `lib.all`, I will use that instead.
