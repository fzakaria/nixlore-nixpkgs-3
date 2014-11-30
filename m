From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos does not ensure bashInteractive is installed when the default shell isn't bash
Date: Sun, 30 Nov 2014 14:22:19 +0000
Message-ID: <4260.c64986741@nixpkgs.nixlore.dev>
In-Reply-To: <4260@nixpkgs.nixlore.dev>
References: <4260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4260#issuecomment-64986741
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is wrap nix-shell with bashInteractive.
