From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security.sudo.extraRules: documentation fix
Date: Sun, 01 Jul 2018 13:30:04 +0000
Message-ID: <42834.c401607059@nixpkgs.nixlore.dev>
In-Reply-To: <42834@nixpkgs.nixlore.dev>
References: <42834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42834#issuecomment-401607059
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be good if this example could be wrapped with `literalExample` (and make it a string) to have it actually persist the comments to the manual, see here how it currently gets rendered: https://nixos.org/nixos/options.html#security.sudo.extrarules
