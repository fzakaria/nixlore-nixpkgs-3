From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update docs for Nginx + ACME. Closes #20698.
Date: Tue, 20 Dec 2016 22:46:33 +0000
Message-ID: <21320.c268381377@nixpkgs.nixlore.dev>
In-Reply-To: <21320@nixpkgs.nixlore.dev>
References: <21320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21320#issuecomment-268381377
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good overall! Especially the new syntax (yay). I thought reloading nginx was sufficient for using the acme certificates after they are retrieved, because none of the configuration itself changes. Not 100% sure though.

Edit: just checked, but it seems reload is already being executed. Is that last paragraph actually needed?

See https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/default.nix#L400
