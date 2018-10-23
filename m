From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud doesn't create the needed groups
Date: Tue, 23 Oct 2018 22:58:38 +0000
Message-ID: <48881.c432451354@nixpkgs.nixlore.dev>
In-Reply-To: <48881@nixpkgs.nixlore.dev>
References: <48881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48881#issuecomment-432451354
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be fixed by making these configurable: https://github.com/NixOS/nixpkgs/blob/7deafa339ee9084b7eedc629f71f3ed21583df6a/nixos/modules/services/web-apps/nextcloud.nix#L361-L364
