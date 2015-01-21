From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable static libraries in "gmp" to allow static linking of Haskell programs.
Date: Wed, 21 Jan 2015 17:38:05 +0000
Message-ID: <5855.c70883648@nixpkgs.nixlore.dev>
In-Reply-To: <5855@nixpkgs.nixlore.dev>
References: <5855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5855#issuecomment-70883648
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, how do you feel about setting `withStatic = true` in the default version of `gmp`?
