From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0 fails to build
Date: Wed, 10 Apr 2019 17:28:21 +0000
Message-ID: <54634.c481785619@nixpkgs.nixlore.dev>
In-Reply-To: <54634@nixpkgs.nixlore.dev>
References: <54634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54634#issuecomment-481785619
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue trying to build Arpack.jl*. Tried to fix by adding arpack to my FHS but no luck: https://gist.github.com/tbenst/8ad52ef739f7785380374582ab83f715. After a couple days of trying to get standard Julia packages working, I'm starting to think that Julia is allergic to NixOS :(

* by build, I mean using julia_11 to enter a Julia console, type ‘]’ to enter Pkg shell, then ‘build Arpack’
