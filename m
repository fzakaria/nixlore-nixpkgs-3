From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools always copies closure content to root of image
Date: Mon, 25 Feb 2019 05:43:43 +0000
Message-ID: <23966.c466879380@nixpkgs.nixlore.dev>
In-Reply-To: <23966@nixpkgs.nixlore.dev>
References: <23966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23966#issuecomment-466879380
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I agree with that, if you `nix-env -i wordpress` it shouldn't pollute your `~/.nix-profile`.
