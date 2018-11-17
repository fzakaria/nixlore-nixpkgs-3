From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: switch the package installation prefix from `nixos.` to `nixpkgs.`
Date: Sat, 17 Nov 2018 12:52:56 +0000
Message-ID: <50427.c439614468@nixpkgs.nixlore.dev>
In-Reply-To: <50427@nixpkgs.nixlore.dev>
References: <50427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50427#issuecomment-439614468
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's evaluated twice when using `nix-env -qaP`. It went from 7s to 12s on my system. Since it will be replaced I think it's alright. For example `nix search` is not affected by that change either.
