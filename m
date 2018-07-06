From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce "wrapCommand" builder
Date: Fri, 06 Jul 2018 05:01:56 +0000
Message-ID: <43074.r134883528@nixpkgs.nixlore.dev>
In-Reply-To: <43074@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074#pullrequestreview-134883528
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice!

I just wonder about the patchShebangs thing, can you comment on that?

I also looked at whether this change may break other nixpkgs configs that are not in the tree, I don't think so, since trivial-builders is augmented and all-pkgs and the build env are the result of merging, so that seems to be ok.

I didn't check all the individual wrapCommands (yet) – so a tentative :+1: from me.

A great idea in any case!
