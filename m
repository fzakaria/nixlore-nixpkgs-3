From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for vmTools with custom NIX_STORE_DIR
Date: Tue, 09 Aug 2016 20:05:29 +0000
Message-ID: <15908.c238674049@nixpkgs.nixlore.dev>
In-Reply-To: <15908@nixpkgs.nixlore.dev>
References: <15908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15908#issuecomment-238674049
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you be able to submit a patch? Most people don't have an alternative path for their nix store so finding someone to help you might be hard.

The fix should be fairly simple, just changing `/nix/store` with the proper variable. However I can't seem to find this available in the nixpkgs scripts. Maybe worth asking in nix-dev.
