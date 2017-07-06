From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin3 not end up on system menu after install
Date: Thu, 06 Jul 2017 19:54:27 +0000
Message-ID: <27067.c313501700@nixpkgs.nixlore.dev>
In-Reply-To: <27067@nixpkgs.nixlore.dev>
References: <27067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27067#issuecomment-313501700
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried adding pgadmin3 to /etc/nixos/configuration.nix? 

I ask because I had a similar issue, I think it was with an XFCE panel plugin, and adding the package to configuration.nix addressed the issue.
