From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: compute extraComponents from config
Date: Thu, 01 Feb 2018 23:25:32 +0000
Message-ID: <34494.rc165519631@nixpkgs.nixlore.dev>
In-Reply-To: <34494.rc165398143@nixpkgs.nixlore.dev>
References: <34494@nixpkgs.nixlore.dev> <34494.rc165398143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34494#discussion_r165519631
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/parse-requirements.py b/pkgs/servers/home-assistant/parse-requirements.py
> @@ -0,0 +1,75 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i python3 -p "python3.withPackages (ps: with ps; [ setuptools ])"

I added a description. Do you think it is clear enough?
