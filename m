From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run tests for neovim
Date: Thu, 14 Feb 2019 03:28:18 +0000
Message-ID: <11009.c463473631@nixpkgs.nixlore.dev>
In-Reply-To: <11009@nixpkgs.nixlore.dev>
References: <11009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11009#issuecomment-463473631
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`functionaltest` for neovim can now be run in nixos-unstable, there is a doCheck setting set to false by default so we can close this.
