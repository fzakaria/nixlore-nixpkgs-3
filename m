From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run second Xorg session: Error compiling keymap (server-1)
Date: Sat, 25 Jun 2016 11:39:12 +0000
Message-ID: <16472.c228535012@nixpkgs.nixlore.dev>
In-Reply-To: <16472@nixpkgs.nixlore.dev>
References: <16472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16472#issuecomment-228535012
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd.services` I guess

Look in `nixpkgs/nixos/modules/services/` for examples (the implementation is generally in the bottom part)

I do not use stock NixOS, though, I just run my own bootscripts, for me it is easier than debugging systemd configuration.
