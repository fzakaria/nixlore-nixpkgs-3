From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/meta.xml: don't encourage users to add a meta.version attribute
Date: Tue, 05 Jan 2016 17:44:53 +0000
Message-ID: <12156.c169077664@nixpkgs.nixlore.dev>
In-Reply-To: <12156@nixpkgs.nixlore.dev>
References: <12156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12156#issuecomment-169077664
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> +1 for making `version` as required attribute to `derivation` for Nix as comparing versions is what Nix does as a supported feature.
> 
> +1 for this PR as a step to move this way (many derivations already pass `version` parameter).

Isn't it a step towards _not_ passing version except as a part of
derivation name?
