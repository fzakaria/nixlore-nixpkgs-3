From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prune unused/unneeded/old versions of llvm
Date: Sat, 04 Aug 2018 12:56:15 +0000
Message-ID: <44372.c410447703@nixpkgs.nixlore.dev>
In-Reply-To: <44372@nixpkgs.nixlore.dev>
References: <44372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44372#issuecomment-410447703
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One alternative might be to at least not (re)building all of them on Hydra all the time, but in any case I'd try to find at least a couple to remove completely.
