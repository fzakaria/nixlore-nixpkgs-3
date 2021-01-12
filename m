From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New package: nltk data?
Date: Tue, 12 Jan 2021 01:07:30 +0000
Message-ID: <56094.c758325346@nixpkgs.nixlore.dev>
In-Reply-To: <56094@nixpkgs.nixlore.dev>
References: <56094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56094#issuecomment-758325346
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice one @p-h - that works for me.

I can't find a link to the nixpkgs versioning guidelines but I believe that in these circumstance the convention is something like `version = "git-2020-01-12";`.

For me, that package consumes 3.9G in the nix store.
I think if this data package is added to nixpkgs, it should not be built by nixos hydra and not mirrored in the hydra cache. Too big!

Is there any reason to split it up? I can't think of any.
