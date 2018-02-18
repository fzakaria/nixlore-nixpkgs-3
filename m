From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using python library with dependencies from another application
Date: Sun, 18 Feb 2018 23:57:13 +0000
Message-ID: <35149.c366560057@nixpkgs.nixlore.dev>
In-Reply-To: <35149@nixpkgs.nixlore.dev>
References: <35149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35149#issuecomment-366560057
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can override `extraPython(3)Packages`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/neovim/wrapper.nix
