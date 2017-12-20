From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locale support in nix-shell --pure
Date: Wed, 20 Dec 2017 08:24:04 +0000
Message-ID: <32848.c352996633@nixpkgs.nixlore.dev>
In-Reply-To: <32848@nixpkgs.nixlore.dev>
References: <32848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32848#issuecomment-352996633
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To explain, the default `glibc` package doesn't contain locale data &ndash; that's separate and `--pure` isn't supposed to see OS data.
