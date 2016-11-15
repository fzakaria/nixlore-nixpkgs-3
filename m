From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild dry-build" just built something.
Date: Tue, 15 Nov 2016 08:47:14 +0000
Message-ID: <20422.c260581866@nixpkgs.nixlore.dev>
In-Reply-To: <20422@nixpkgs.nixlore.dev>
References: <20422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20422#issuecomment-260581866
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is it is because of import from derivation (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/cjdns.nix#L32). Eelco already mentioned this in in another thread
