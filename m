From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merging x-updates
Date: Wed, 08 May 2013 19:58:38 +0000
Message-ID: <490.c17629966@nixpkgs.nixlore.dev>
In-Reply-To: <490@nixpkgs.nixlore.dev>
References: <490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490#issuecomment-17629966
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, after much testing and discussion, my WIP is here https://github.com/vcunat/nixpkgs/tree/p/mesa

Current status:
- driver-less mesa has 7 MB and doesn't need LLVM :-)
- size of llvm got down to ~80 MB (due to dynamic linking, but that seems to cause problems elsewhere)
- the mesa drivers have 200 MB together
