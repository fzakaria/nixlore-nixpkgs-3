From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4: compiler and package fixes
Date: Fri, 19 Jan 2018 12:00:35 +0000
Message-ID: <34023.r90089313@nixpkgs.nixlore.dev>
In-Reply-To: <34023@nixpkgs.nixlore.dev>
References: <34023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34023#pullrequestreview-90089313
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would be happy to merge a version of this PR that adds the compiler plus an empty configuration-ghc-8.4.x.nix file that defines nothing but the core packages. The version with all those overrides defined, however, scares me because it's seems like a really bad idea totally intransparent where these settings come from and how they are going to be maintained in the future.
