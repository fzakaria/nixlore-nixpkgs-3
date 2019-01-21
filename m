From: "develop7" <develop7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error installing hledger and hledger-ui to the same env
Date: Mon, 21 Jan 2019 15:18:05 +0000
Message-ID: <53936.c456108234@nixpkgs.nixlore.dev>
In-Reply-To: <53936@nixpkgs.nixlore.dev>
References: <53936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53936#issuecomment-456108234
X-GitHub-Login: develop7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ya, the `embeddedfiles` piece seems to be the problem:

https://github.com/NixOS/nixpkgs/blob/d637039acfae15295e288a55a73741b4561ef300/pkgs/development/haskell-modules/configuration-common.nix#L972
