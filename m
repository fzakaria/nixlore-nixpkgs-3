From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: clarify package and module option naming
Date: Fri, 15 Dec 2017 14:08:09 +0000
Message-ID: <31668.c352014161@nixpkgs.nixlore.dev>
In-Reply-To: <31668@nixpkgs.nixlore.dev>
References: <31668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31668#issuecomment-352014161
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer to 1) unify case in directory name, derivation name, and top-level attribute name, 2) use whatever upstream has come up with instead of inventing our own version of the name.

I believe that would make Nixpkgs much easier to work with, because no one would have to learn the attribute name in Nix, only the actual package name. Similarly, if someone wants to find an artifact in Nix store, they could use the same name. It also might improve searchability. 

It would be simpler, too: there would be only one name instead of several that may or may not be different depending on the context.
