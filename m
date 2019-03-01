From: "acyuta108" <acyuta108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Proposal to changes in contribution guidelines for custom nixpkgs
Date: Fri, 01 Mar 2019 14:54:06 +0000
Message-ID: <56545.c468690949@nixpkgs.nixlore.dev>
In-Reply-To: <56545@nixpkgs.nixlore.dev>
References: <56545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56545#issuecomment-468690949
X-GitHub-Login: acyuta108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra 
>  -1 on adding undiscoverable READMEs

How is a Github README undiscoverable when it is indexed by [_insert your favorite search engine name here_]? In my short life (3 weeks) using Nix, I have found 75% of the packages I search/need in Google, linking directly into this Github repo, since the cli (`nix-env -qa`) does not return (fuzzy) results unless I know the "correct" name of the package. Try searching `nix-env -qaP shadowsocks`, there is [2 packages](https://github.com/NixOS/nixpkgs/search?q=shadowsocks&unscoped_q=shadowsocks) but neither one is returned by the cli (nor GH general search unless you "Search this repository"). Google finds them no problem. Maybe there's a way to search meta data (description) through the cli I don't know about?
That's still not address the lack of configuration documentation.

> Using Nixpkgs should not require browsing the Nixpkgs source tree.

Indeed, so what is your solution? 
I am suggesting one which I am pretty sure is *not* the canonical/correct one, but it fixes the issue I am addressing, which I strongly believe should be addressed.
