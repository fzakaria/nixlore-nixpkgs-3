From: "aplaice" <aplaice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Mon, 08 May 2023 13:03:57 +0000
Message-ID: <9415.c1538325464@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-1538325464
X-GitHub-Login: aplaice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If someone can point me to the nix manual source, I can create a PR with the warning.

If you mean the "stand-alone" nix manual (for instance the ["Installing a Binary Distribution"](https://nixos.org/manual/nix/stable/installation/installing-binary.html) page), then the corresponding source is here:

https://github.com/NixOS/nix/blob/master/doc/manual/src/installation/installing-binary.md

(This is not a recommendation that this is necessarily the correct point to add the warning, though!)
