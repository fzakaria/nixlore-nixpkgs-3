From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxml header files location problem
Date: Mon, 28 Dec 2015 19:42:01 +0000
Message-ID: <11993.c167637235@nixpkgs.nixlore.dev>
In-Reply-To: <11993@nixpkgs.nixlore.dev>
References: <11993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11993#issuecomment-167637235
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar thank you for help. Looks like lxml is already using pkgconfig but I had no it installed.
1. Still weird why there is one more directory level in the path
2. Why do you think that `nix-shell -p libxml2` could be helpful here, how it's different than `nix-env -iA nixos.libxml2`?
