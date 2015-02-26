From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build haskell-hmatrix with OpenBLAS instead of ATLAS/liblapack
Date: Thu, 26 Feb 2015 13:10:11 +0000
Message-ID: <6392.c76175172@nixpkgs.nixlore.dev>
In-Reply-To: <6392@nixpkgs.nixlore.dev>
References: <6392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6392#issuecomment-76175172
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't think of a reason to stick with ATLAS. The Hydra builds of ATLAS and OpenBLAS both have poor performance, but OpenBLAS is easier for users to build locally.
