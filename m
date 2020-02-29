From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.GlibObjectIntrospection: needs cairo to build test libs
Date: Sat, 29 Feb 2020 23:36:55 +0000
Message-ID: <68115.c593006122@nixpkgs.nixlore.dev>
In-Reply-To: <68115@nixpkgs.nixlore.dev>
References: <68115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68115#issuecomment-593006122
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar unfortunately since I'm not a perl person I think I would struggle to fix this. I stumbled upon this when trying to get another package to build which depends on this one. This means I may have to abandon the PR, or it can be merged so that at least the breakage is visible.
