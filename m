From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross glibc retains references to static gcc
Date: Wed, 21 Feb 2018 02:02:56 +0000
Message-ID: <35251.c367188885@nixpkgs.nixlore.dev>
In-Reply-To: <35251@nixpkgs.nixlore.dev>
References: <35251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35251#issuecomment-367188885
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> $ nix why-depends /nix/store/dpm7mia5w73bazhdp208qxq8k5l4wwvy-glibc-2.27-riscv64-unknown-linux-gnu/ /nix/store/rq593rsgmzl8mbx4khjx0gla3ws6nyn3-gcc-7.3.0-riscv64-unknown-linux-gnu-stage-static/
> /nix/store/dpm7mia5w73bazhdp208qxq8k5l4wwvy-glibc-2.27-riscv64-unknown-linux-gnu
> ╚═══lib/Scrt1.o: …...................../nix/store/rq593rsgmzl8mbx4khjx0gla3ws6nyn3-gcc-7.3.0-riscv64-unknown-linux…
>     => /nix/store/rq593rsgmzl8mbx4khjx0gla3ws6nyn3-gcc-7.3.0-riscv64-unknown-linux-gnu-stage-static
