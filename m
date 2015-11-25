From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Wed, 25 Nov 2015 09:09:21 +0000
Message-ID: <7701.c159543025@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-159543025
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except for missing binaries ATM, I believe it's a good time for interested nixers to start testing this branch.

@edolstra: what about that hydra jobset? We agreed on it during NixCon. (Assuming the out-of-disk errors are resolved for now.) For now I suggest to have low scheduling shares and check interval, and no e-mails to maintainers yet, as the first wave of build problems should be easily fixed directly by those who understand what the splitting does (e.g. me).

I suggest to either remove http://hydra.nixos.org/jobset/nixpkgs/multiple-outputs or reuse it (and perhaps rename to the branch name _closure-size_).
