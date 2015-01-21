From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable static libraries in "gmp" to allow static linking of Haskell programs.
Date: Wed, 21 Jan 2015 17:35:46 +0000
Message-ID: <5855.c70883198@nixpkgs.nixlore.dev>
In-Reply-To: <5855@nixpkgs.nixlore.dev>
References: <5855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5855#issuecomment-70883198
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really see what is to be gained by using the same libgmp, except for saving ~2MB of space (which is nothing compared to Haskell packages). And, as pointed out, for some use cases the additional costs are rather high.
