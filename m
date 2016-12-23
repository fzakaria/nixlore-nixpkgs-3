From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: mesa bleeding edge
Date: Fri, 23 Dec 2016 09:31:13 +0000
Message-ID: <20454.c268962887@nixpkgs.nixlore.dev>
In-Reply-To: <20454@nixpkgs.nixlore.dev>
References: <20454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20454#issuecomment-268962887
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if I can get to this properly within several days. Quick thoughts:
- I do dislike the amount of copying in llvmPackages.  I hope we could eradicate that at least for newly-added major versions.
- We [typically don't add](http://nixos.org/nixpkgs/manual/#sec-versioning) multiple versions of packages. I'm personally not opposed to this case (llvm+mesa), as a way of preparing for the next major release, even if (almost) noone would use the testing packages.
