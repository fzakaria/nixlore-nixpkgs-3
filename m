From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should use nix.* options when building nixpkgs
Date: Wed, 14 Jun 2017 16:22:00 +0000
Message-ID: <8160.c308483791@nixpkgs.nixlore.dev>
In-Reply-To: <8160@nixpkgs.nixlore.dev>
References: <8160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8160#issuecomment-308483791
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can also `nixos-rebuild --option build-cores 12` to temporarily override any option at runtime
