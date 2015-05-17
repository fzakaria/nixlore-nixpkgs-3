From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng.overrideScope drops all scopes except self
Date: Sun, 17 May 2015 19:07:20 +0000
Message-ID: <7873.c102835890@nixpkgs.nixlore.dev>
In-Reply-To: <7873@nixpkgs.nixlore.dev>
References: <7873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7873#issuecomment-102835890
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of https://github.com/NixOS/nixpkgs/issues/6192. In short: we have a fix for this issue, but Nix runs out of memory trying to evaluate the package set with that fix applied.
