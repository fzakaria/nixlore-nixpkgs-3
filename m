From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gst-python: Use correct package set
Date: Wed, 02 Aug 2017 08:57:35 +0000
Message-ID: <27805.c319612238@nixpkgs.nixlore.dev>
In-Reply-To: <27805@nixpkgs.nixlore.dev>
References: <27805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27805#issuecomment-319612238
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you elaborate what you mean?

I mean setting `pythonPackages = self;` as an attribute of `self` in `python-packages.nix` instead of an extra argument to `callPackage` as it's done in these places (and more):

https://github.com/expipiplus1/nixpkgs/blob/23272981863b0095765449f674b228376e1d1387/pkgs/top-level/python-packages.nix#L85
https://github.com/expipiplus1/nixpkgs/blob/23272981863b0095765449f674b228376e1d1387/pkgs/top-level/python-packages.nix#L224
https://github.com/expipiplus1/nixpkgs/blob/23272981863b0095765449f674b228376e1d1387/pkgs/top-level/python-packages.nix#L228
