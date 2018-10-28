From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Uninformative error "operation is only supported by LocalStore" after 17.09->18.09 upgrade
Date: Sun, 28 Oct 2018 18:34:56 +0000
Message-ID: <48470.c433729960@nixpkgs.nixlore.dev>
In-Reply-To: <48470@nixpkgs.nixlore.dev>
References: <48470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48470#issuecomment-433729960
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Er, never mind. After removing the unstable channel, I now see the forking behaviour of https://github.com/NixOS/nixpkgs/issues/48470#issuecomment-431719519 when I try to update packages with `nix-env -u --always --no-build-output \*`, instead of the `operation is only supported by LocalStore` error.
