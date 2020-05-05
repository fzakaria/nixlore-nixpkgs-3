From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fira-code-symbols: 20160811 -> 20191205
Date: Tue, 05 May 2020 13:03:43 +0000
Message-ID: <75034.rc420091253@nixpkgs.nixlore.dev>
In-Reply-To: <75034.patch.a94ef08dfdf1@nixpkgs.nixlore.dev>
References: <75034@nixpkgs.nixlore.dev> <75034.patch.a94ef08dfdf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75034#discussion_r420091253
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-code/fira_code_patch.py b/pkgs/data/fonts/fira-code/fira_code_patch.py
> @@ -0,0 +1,50 @@
> +#!/bin/env python3

#! not necessary b/c it's being run by python interpreter explicitly
