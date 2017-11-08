From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add support for default routing
Date: Wed, 08 Nov 2017 04:46:47 +0000
Message-ID: <31250.rc149574850@nixpkgs.nixlore.dev>
In-Reply-To: <31250.patch.822521334809@nixpkgs.nixlore.dev>
References: <31250@nixpkgs.nixlore.dev> <31250.patch.822521334809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31250#discussion_r149574850
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wireguard/wg-default.sh b/pkgs/os-specific/linux/wireguard/wg-default.sh
> @@ -0,0 +1,48 @@
> +#! /usr/bin/env bash

This has code from wg-quick and therefore needs my copyright readded.
```
# Copyright (C) 2016-2017 Jason A. Donenfeld <Jason@zx2c4.com>. All Rights Reserved.
#
# This file is licensed under the GPLv2 as published by the Free Software Foundation.
```
