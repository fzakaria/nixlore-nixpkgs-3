From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 0.31.1 -> 0.32.1
Date: Wed, 08 Jan 2020 09:43:59 +0000
Message-ID: <75545.c571970094@nixpkgs.nixlore.dev>
In-Reply-To: <75545@nixpkgs.nixlore.dev>
References: <75545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75545#issuecomment-571970094
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KimBurgess, upstream changed from llvm 4 to 8, while we are currently using llvm 7 so looks like crystal isn't too picky about the llvm version. I suggest we don't do anything special and just use whatever is the default llvm in nixpkgs.
