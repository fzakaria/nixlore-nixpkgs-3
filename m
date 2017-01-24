From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update django guardian
Date: Tue, 24 Jan 2017 08:33:14 +0000
Message-ID: <22025.c274740309@nixpkgs.nixlore.dev>
In-Reply-To: <22025@nixpkgs.nixlore.dev>
References: <22025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22025#issuecomment-274740309
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, I’ve moved it out of the python-packages.nix file. I’ve also moved pytest while I was at it (but I am not quite satisfied of hew the overrides ends up being written, any better idea?).

I think we should copy the expressions instead of overriding them. 

> Also, the question still remains. Do we lay out all the new *.nix files flat in pkgs/development/python-modules? There will be a huge amount of files at the end. This is not unmanageable, but if we want another organization (thematic as in the rest of nixpkgs or other), it is a good time to make the choice ;)

If we need to subgroup, then in my opinion we should subgroup on first character of the name.
