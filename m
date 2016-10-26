From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We have a ton of db versions
Date: Wed, 26 Oct 2016 21:32:24 +0000
Message-ID: <19897.c256483458@nixpkgs.nixlore.dev>
In-Reply-To: <19897@nixpkgs.nixlore.dev>
References: <19897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19897#issuecomment-256483458
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/db/clang-5.3.patch) for `llvm-3.8` needs to be applied to each version.
It looks like I almost have to create a new one for each version, and I'm not sure if it's a good idea to solve this with substitution.
