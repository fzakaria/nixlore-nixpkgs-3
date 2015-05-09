From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add information about git-based pkgs
Date: Sat, 09 May 2015 07:40:20 +0000
Message-ID: <6539.c100441878@nixpkgs.nixlore.dev>
In-Reply-To: <6539@nixpkgs.nixlore.dev>
References: <6539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6539#issuecomment-100441878
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm OK with it. The formulation really works only for master of git-controlled projects, but that seems to be the vast majority of use cases. We might figure out the rest later, when we encounter it more. 

The "pre"-style (see above) has some advantages IMO, but it really depends on how people typically want to use the package with nix-env, and there I don't see a strong preference, so perhaps it's useless to try to find some complex rules ATM.

_A nitpick: I would personally replace "then" by a comma (or just add the comma)._
