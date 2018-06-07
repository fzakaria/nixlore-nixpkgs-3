From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Thu, 07 Jun 2018 08:07:28 +0000
Message-ID: <41499.c395331387@nixpkgs.nixlore.dev>
In-Reply-To: <41499@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#issuecomment-395331387
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to know, thanks! I removed the override.

I replaced patches with fetchpatch that is the suggested method (it's ugly to have all of them in all-packages.nix, any suggestion?)

I also updated julia-git to actually be the latest git version as of now. It's compiling fine too

edit: removed version 0.5
