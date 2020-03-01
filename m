From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.stack: get building with ghc882
Date: Sun, 01 Mar 2020 01:42:03 +0000
Message-ID: <81373.c593028738@nixpkgs.nixlore.dev>
In-Reply-To: <81373@nixpkgs.nixlore.dev>
References: <81373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81373#issuecomment-593028738
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i feel like the stack-ghc882-support.patch should be upstreamed (if not already)

These patches have not been upstreamed.  Normally I hate carrying around patches in our source tree, but let me give my reasons for not upstreaming this:

1. The currently released version of stack is 2.1.3.1.  However, upstream `master` has already diverged significantly from the code for 2.1.3.1.  It is not clear that upstreaming this patch would even be helpful for the `stack` developers.
1. The actual patch is very simple.  Any of the `stack` developers would be able to figure out these changes easily.  I wouldn't really be saving anyone any time by upstreaming it.
