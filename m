From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prefix haskell package name with "haskell-"
Date: Sat, 26 May 2018 22:49:40 +0000
Message-ID: <41029.c392292856@nixpkgs.nixlore.dev>
In-Reply-To: <41029@nixpkgs.nixlore.dev>
References: <41029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41029#issuecomment-392292856
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is fine to look at other things in repology. But shouldn’t haskell packages be prefixed regardless of how repology works? That’s at least consistent with how most other language packages work. In addition they’ll be grouped together in the package search & avoid potential name collisions with non-Haskell packages.
