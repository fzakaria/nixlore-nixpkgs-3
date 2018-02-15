From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update LLVM default 4 -> 5
Date: Thu, 15 Feb 2018 21:47:23 +0000
Message-ID: <33374.c366072362@nixpkgs.nixlore.dev>
In-Reply-To: <33374@nixpkgs.nixlore.dev>
References: <33374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33374#issuecomment-366072362
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with a fix, I wonder whether to just merge the hydra-built commit with the fix commit atop, directly to master... as I'd rather finish this iteration before rebuilding the world again.  Alternatives I can see: (2) temporary revert or (3) yet another temporary branch and jobset.
