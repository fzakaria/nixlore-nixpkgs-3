From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: compute extraComponents from config
Date: Thu, 01 Feb 2018 15:52:21 +0000
Message-ID: <34494.rc165398143@nixpkgs.nixlore.dev>
In-Reply-To: <34494.patch.78c2ca326e43@nixpkgs.nixlore.dev>
References: <34494@nixpkgs.nixlore.dev> <34494.patch.78c2ca326e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34494#discussion_r165398143
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/parse-requirements.py b/pkgs/servers/home-assistant/parse-requirements.py
> @@ -0,0 +1,75 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i python3 -p "python3.withPackages (ps: with ps; [ setuptools ])"

Can you describe in the header how this script works? E.g., how does it determine the requirements? I see it tries to match requirements to the available Nix packages. Roughly describing in text what it does is useful.
