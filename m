From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make firefox the default browser
Date: Mon, 24 Sep 2018 19:23:42 +0000
Message-ID: <47204.c424094459@nixpkgs.nixlore.dev>
In-Reply-To: <47204@nixpkgs.nixlore.dev>
References: <47204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47204#issuecomment-424094459
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think consistency between .ova and .iso is good to have. I agree that we should work on making these smaller. We end up pulling in GCC, Qt4, LLVM lib, etc. There is lots of room for improvements.

https://github.com/NixOS/nixpkgs/issues/47292
