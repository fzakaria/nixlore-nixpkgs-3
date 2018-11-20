From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not change current directory
Date: Tue, 20 Nov 2018 00:08:41 +0000
Message-ID: <50778.c440088057@nixpkgs.nixlore.dev>
In-Reply-To: <50778@nixpkgs.nixlore.dev>
References: <50778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50778#issuecomment-440088057
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get the same working directory before and after the call to `nix-shell`, which I believe is the intended behavior. 

I think the "expected" behavior of this ticket is not the intent of the tool. It sounds like @s9gf4ult is running `nix-shell` from their `HOME` directory (see step 1, open a new terminal).
