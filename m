From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: 3.6.11.1 -> 3.6.12
Date: Sat, 08 Feb 2020 22:21:41 +0000
Message-ID: <79518.c583782533@nixpkgs.nixlore.dev>
In-Reply-To: <79518@nixpkgs.nixlore.dev>
References: <79518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79518#issuecomment-583782533
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libtasn1` is a dependency of `gnutls` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gnutls/default.nix#L63).

Anyway, I have not experienced problem building gnutls and running tests even without updating libtasn1 on my platform.

I just think it would make sens to consider those two MR together, since they are related.
