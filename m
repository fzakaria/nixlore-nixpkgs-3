From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation changes have made undocumented, breaking changes to NixOS
Date: Fri, 07 Sep 2018 20:07:16 +0000
Message-ID: <46320.c419551818@nixpkgs.nixlore.dev>
In-Reply-To: <46320@nixpkgs.nixlore.dev>
References: <46320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46320#issuecomment-419551818
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arg! thing are working but something keeps on clobbering `localSystem`'s default. ~~I thought it was  `nixos/lib/eval-config.nix`'s `system` paramter, but it it something else.~~ The sooner we can get rid of all these systems, the better...

Edit it was that.
