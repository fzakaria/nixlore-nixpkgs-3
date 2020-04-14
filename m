From: "HugoReeves" <HugoReeves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2020-04-06 -> 2020-04-20
Date: Tue, 14 Apr 2020 21:21:28 +0000
Message-ID: <85243.c613687854@nixpkgs.nixlore.dev>
In-Reply-To: <85243@nixpkgs.nixlore.dev>
References: <85243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85243#issuecomment-613687854
X-GitHub-Login: HugoReeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for packaging rust-analyzer!
Was able to build and execute on NixOS and MacOS Catalina.

I'm not involved with any of these packages, but, I believe removing quotes around the URLs in nodePackages is probably not a good idea. I think I read somewhere that future versions of the Nix language might look to remove the special syntax for URLs, so keeping the URLs in quotes is probably a good idea.

You're also changing a package which isn't really associated with rust-analyzer, so if you want to make the edits to nodePackages they should probably get their own PR.
Just my thoughts, thanks again.
