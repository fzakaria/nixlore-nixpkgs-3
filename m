From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution doesn't work
Date: Wed, 24 Jul 2024 16:28:21 +0000
Message-ID: <12756.c2248442776@nixpkgs.nixlore.dev>
In-Reply-To: <12756@nixpkgs.nixlore.dev>
References: <12756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12756#issuecomment-2248442776
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be great if just doing `programs.evolution.enable = true;` pulls in the required dependencies.

It is the case now
https://github.com/NixOS/nixpkgs/blob/575f3027caa1e291d24f1e9fb0e3a19c2f26d96b/nixos/modules/services/desktops/gnome/evolution-data-server.nix#L49-L55
