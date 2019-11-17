From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Python test driver: Python package and Sphinx docs
Date: Sun, 17 Nov 2019 11:41:03 +0000
Message-ID: <73496.rc347131532@nixpkgs.nixlore.dev>
In-Reply-To: <73496.patch.94c6b6adf48d@nixpkgs.nixlore.dev>
References: <73496@nixpkgs.nixlore.dev> <73496.patch.94c6b6adf48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73496#discussion_r347131532
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/nixos_test_driver/nixos_test_driver.py b/nixos/lib/test-driver/nixos_test_driver/nixos_test_driver.py
> @@ -1,4 +1,10 @@
> -#! /somewhere/python3
> +"""
> +NixOS test driver
> +=================
> +"""
> +__version__ = "0.1"

is there some way to give the driver a central version number that can be reused so we have only one definition? (e.g. nixos/lib/test-driver/nixos_test_driver/doc/conf.py has such a field, too)
