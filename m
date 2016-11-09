From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install google-fonts: hash mismatch
Date: Wed, 09 Nov 2016 18:41:54 +0000
Message-ID: <20282.c259491103@nixpkgs.nixlore.dev>
In-Reply-To: <20282@nixpkgs.nixlore.dev>
References: <20282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20282#issuecomment-259491103
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/google-fonts/default.nix looks really strange to me, in effect trying to be a "two-level" fixed-output derivation. @manveru, do you know what's up with that?
