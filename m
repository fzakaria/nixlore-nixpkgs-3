From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] Doxygen Docs for Nixpkgs Internals
Date: Thu, 08 Feb 2018 16:57:29 +0000
Message-ID: <34558.c364177056@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558#issuecomment-364177056
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh With that option enabled, I just have to add Doxygen generation to doc/default.nix and tell the docstring builder to look at its output.

I've now labelled strings.nix as a member of `lib` so it shows up [here](http://people.tamu.edu/~luke.adams/doxygen-nixpkgs/modules.html). All functions in other files will show up there as long as they are marked as members of lib. I'm not sure how to get Doxygen to generate docs from .sh files, but it would be trivial to create a markdown file for each one and document it that way
