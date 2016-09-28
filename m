From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add AMDGPU-PRO driver
Date: Wed, 28 Sep 2016 15:06:54 +0000
Message-ID: <18861.c250195312@nixpkgs.nixlore.dev>
In-Reply-To: <18861@nixpkgs.nixlore.dev>
References: <18861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18861#issuecomment-250195312
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I think I need to rebase to fix these build errors.

Travis for nixpkgs seems completely broken ATM, if you mean that. EDIT: hmm, this travis output is different than the completely bogus one I saw in a different PR a while ago... but don't get bothered by travis anyway.

> Also, I suppose I should add myself as maintainer.

That would be good, especially if you would generally support user's problems with the driver, so they would know whom to ping. Hydra won't build unfree stuff, so you can't get build failure notifications...
