From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of grub timeout
Date: Tue, 27 May 2014 17:47:27 +0000
Message-ID: <2776.c44309815@nixpkgs.nixlore.dev>
In-Reply-To: <2776@nixpkgs.nixlore.dev>
References: <2776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2776#issuecomment-44309815
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also. Does anyone have an idea why `grub.cfg` generation is done through XML? Right now grub module writes `grub-config.xml` to Nix store which is later parsed by a perl script to generate `grub.cfg`. :open_mouth:
