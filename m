From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 05 Aug 2019 17:11:32 +0000
Message-ID: <43795.c518319295@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-518319295
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar If the `.drv` is different, then perhaps you're on a different commit? I'm on `static-haskell-nix` commit `71d3aaa533687c2b11091f04b8a2abddfe8b99af`. Also don't forget to update submodules with `git submodule update --init --recursive`.
