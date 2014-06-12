From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Stdenv updates
Date: Thu, 12 Jun 2014 07:25:17 +0000
Message-ID: <2798.c45837559@nixpkgs.nixlore.dev>
In-Reply-To: <2798@nixpkgs.nixlore.dev>
References: <2798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2798#issuecomment-45837559
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that build machines are hopefully OK, it would be nice to re-restart the thousands of aborted jobs in the last evaluation here and on master (I don't know if some other branch got heavily affected).

I think we could merge this evening (European time). Darwin will take many days to catch up. In the earlier version of this branch, the only big failure was ghc on darwin, but that's confirmed to build now.
http://hydra.nixos.org/eval/1120602?compare=1117862&full=1
http://hydra.nixos.org/job/nixpkgs/vcunat-stdenv/haskellPackages.ghc.x86_64-darwin
