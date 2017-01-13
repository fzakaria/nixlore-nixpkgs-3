From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make cross-compiling with the crossSystem argument work (v2)
Date: Fri, 13 Jan 2017 18:06:19 +0000
Message-ID: <21388.r16503271@nixpkgs.nixlore.dev>
In-Reply-To: <21388@nixpkgs.nixlore.dev>
References: <21388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21388#pullrequestreview-16503271
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@DavidEGrayson Sorry for being slow. While I prefer the more general approach of my PR long term, that one is somewhat blocked on review. Also it would be nice to get cross into a better stage for my own comparing hashes in that one.

I don't want to penalize you for mine being blocked, so even though my PRs would mean undoing some of the work here, I'm now willing to merge this as soon as you

1. make these changes

2. make as many tests as possible part of `release-cross.nix` (recall my https://github.com/NixOS/nixpkgs/pull/21414). For example, or `rpiCrossSystem` is slightly different right? Maybe we want both variants in there? Maybe put the rest in `maintainers/scripts` (e.g. the HEAD, HEAD^ comparing ones)?

It would be great to get the green light from Travis too, but I understand that's often broken for silly reasons.
