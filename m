From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It's impossible to override expressions that have "meta.broken = true" set.
Date: Fri, 19 Jan 2018 12:18:17 +0000
Message-ID: <7541.c358950840@nixpkgs.nixlore.dev>
In-Reply-To: <7541@nixpkgs.nixlore.dev>
References: <7541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7541#issuecomment-358950840
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, unfortunately, this change had the undesired side-effect of re-enabling the builds of all kinds of broken packages on Hydra, so now I get hundreds of evaluation errors where there used to be none, i.e.: https://hydra.nixos.org/jobset/nixpkgs/haskell-updates#tabs-errors.

How am I supposed to remedy that issue?
