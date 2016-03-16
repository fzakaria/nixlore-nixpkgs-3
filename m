From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: declare missing runtime packages
Date: Wed, 16 Mar 2016 22:12:52 +0000
Message-ID: <13939.c197578846@nixpkgs.nixlore.dev>
In-Reply-To: <13939@nixpkgs.nixlore.dev>
References: <13939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13939#issuecomment-197578846
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What type of packages do you want to add? Packages that are in Nixpkgs, or other ones, like those that you develop?

Is your intention to use an IPython Notebook server with a fixed set of packages? Or do you want to be able to quickly modify your package set and possibly use development/editable mode? 

If you want the latter (I use that a lot), then use `nix-shell`. You will have to write a Nix expression in that case.

If you want the former, then you might want to create a NixOS module. I have no experience with that, but I think @aragnon made one.
