From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] nixos-module: taiga (TaigaIO project management platform)
Date: Tue, 16 May 2017 16:23:24 +0000
Message-ID: <25744.rc116791068@nixpkgs.nixlore.dev>
In-Reply-To: <25744.patch.e23de57f27e7@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev> <25744.patch.e23de57f27e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744#discussion_r116791068
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taiga-back/taiga-back-setup.py b/pkgs/development/python-modules/taiga-back/taiga-back-setup.py
> @@ -0,0 +1,95 @@
> +#!/usr/bin/env python
> +# -*- coding: utf-8 -*-
> +
> +from setuptools import setup, find_packages
> +
> +setup(
> +    name = 'taiga-back',

@juanfran another side-request from this nixos-pull-request: can we get a setup.py in taiga-back ?
