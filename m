From: "fmnxl" <fmnxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: add emulator v29.3.6
Date: Mon, 09 Mar 2020 16:07:54 +0000
Message-ID: <78623.c596622588@nixpkgs.nixlore.dev>
In-Reply-To: <78623@nixpkgs.nixlore.dev>
References: <78623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78623#issuecomment-596622588
X-GitHub-Login: fmnxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucafavatella Thanks for your comment. Yes, this was a quick fix to get emulator v29.

Like you said the long term solution should be to get generate.sh t run and run regularly and auto updates the `generated` files.

I'm not a Nix expert, but I'm not sure why the `generated` files are part of this package. If it can be built by the user, then we won't need to maintain this package for every version upgrade.. I guess it's something to do with determinism.
