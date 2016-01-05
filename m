From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/meta.xml: don't encourage users to add a meta.version attribute
Date: Tue, 05 Jan 2016 14:59:52 +0000
Message-ID: <12156.c169025453@nixpkgs.nixlore.dev>
In-Reply-To: <12156@nixpkgs.nixlore.dev>
References: <12156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12156#issuecomment-169025453
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for making `version` as required attribute to `derivation` for Nix as comparing versions is what Nix does as a supported feature.

+1 for this PR as a step to move this way (many derivations already pass `version` parameter).
