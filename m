From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Mon, 28 Oct 2019 14:36:28 +0000
Message-ID: <71684.rc339598314@nixpkgs.nixlore.dev>
In-Reply-To: <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r339598314
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -0,0 +1,680 @@
> +#! /somewhere/python3
> +
> +from __future__ import print_function
> +from xml.sax.saxutils import XMLGenerator

Can we split some of the classes into separate files? I was a bit baffled about why we need to generate xml, and the list is quite long.
