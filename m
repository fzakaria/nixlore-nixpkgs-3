From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use avr-gcc
Date: Fri, 12 Oct 2018 18:03:20 +0000
Message-ID: <48205.c429410746@nixpkgs.nixlore.dev>
In-Reply-To: <48205@nixpkgs.nixlore.dev>
References: <48205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48205#issuecomment-429410746
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The little bits of ceremony of having a file for `builder` (rather than a string) and sourcing `$stdenv/setup` to get `coreutils` on `$PATH` are needed (I think) when building as part of `nixpkgs`.
