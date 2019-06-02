From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passthru.updateScript is a little hard to use
Date: Sun, 02 Jun 2019 07:58:54 +0000
Message-ID: <61935.c498008669@nixpkgs.nixlore.dev>
In-Reply-To: <61935@nixpkgs.nixlore.dev>
References: <61935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61935#issuecomment-498008669
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized there are some uses of `passthru.updateScript` outside of `nixpkgs`: https://github.com/mozilla/nixpkgs-mozilla/blob/2ff87ba7e9c2cea747a88545dfe13702e7386628/pkgs/servo/default.nix#L96-L101

so perhaps we do not want to limit `maintainers/scripts/update.nix` to `nixpkgs` as in https://github.com/NixOS/nixpkgs/commit/36b2012447b936a1a638e2ddae17507bab8fc839.

What do you think @garbas?
