From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Wed, 12 Jan 2022 06:15:44 +0000
Message-ID: <55276.c1010675768@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-1010675768
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could add `/usr/lib` into that patch as well (only for NSS module loading, to make nix-built binaries and NSS behave better on non-NixOS without nscd running), but that should be a followup.

Would be nice to have something like that working, however, how can that work if the NSS modules in `/usr/lib` are built with a different glibc?
