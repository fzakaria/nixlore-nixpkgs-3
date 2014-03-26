From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Wed, 26 Mar 2014 21:26:21 +0000
Message-ID: <2020.c38742029@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38742029
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Hydra does not build packages that depend on a package marked as unfree.
- The nature of software patents is such that almost any non-trivial piece of software infringes upon some patents. If you worry about that too much, you shouldn't be distributing any software.
- It doesn't matter whether Nixpkgs is legal everywhere. What matters is whether it's legal in the Netherlands (and maybe Ireland, given the location of the nixos.org server). IANAL, etc.
- For the specific case of Infinality, given that (as far as I know) no major Linux distribution uses it, it can hardly be described as essential. So we should probably just turn it off. (Which also gets rid of bugs like #663).
