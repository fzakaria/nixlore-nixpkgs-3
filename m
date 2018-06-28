From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: http -> https sources
Date: Thu, 28 Jun 2018 16:26:21 +0000
Message-ID: <42676.c401093720@nixpkgs.nixlore.dev>
In-Reply-To: <42676@nixpkgs.nixlore.dev>
References: <42676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42676#issuecomment-401093720
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I'll test this in a few hours by doing a `nix-build -A stdenv --option substitute false`, fixing conflicts after that.

As a side effect of the merging of this PR, a whole lot of @r-ryantm updates will result in merge conflicts heh
