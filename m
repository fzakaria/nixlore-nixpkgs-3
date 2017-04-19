From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra tests fail on nixos-17.03
Date: Wed, 19 Apr 2017 14:16:47 +0000
Message-ID: <25016.c295285447@nixpkgs.nixlore.dev>
In-Reply-To: <25016@nixpkgs.nixlore.dev>
References: <25016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25016#issuecomment-295285447
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's in the new `perl-bindings` derivation you'll find under the Nix derivation. So you might need to add `nix.perl-bindings` to the Hydra `buildInputs`.
