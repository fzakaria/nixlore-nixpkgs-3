From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add library function for building Stack projects.
Date: Wed, 03 Feb 2016 15:57:14 +0000
Message-ID: <11687.c179309096@nixpkgs.nixlore.dev>
In-Reply-To: <11687@nixpkgs.nixlore.dev>
References: <11687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11687#issuecomment-179309096
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'm basically in favor of the change, but I'm unhappy about the notion of adding this function to the top-level of the `haskell` namespace. Currently, we have `haskell.compiler` for compilers, `haskell.packages`  for package sets, and `haskell.lib` for functions. I'd prefer `buildStackProject` to live in `haskell.lib` hierarchy -- where it belongs, IMHO.
