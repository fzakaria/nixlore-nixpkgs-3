From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add lifx component dependencies
Date: Thu, 14 Feb 2019 19:12:00 +0000
Message-ID: <55658.rc256972018@nixpkgs.nixlore.dev>
In-Reply-To: <55658.rc256596077@nixpkgs.nixlore.dev>
References: <55658@nixpkgs.nixlore.dev> <55658.rc256596077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55658#discussion_r256972018
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiolifx-effects/default.nix b/pkgs/development/python-modules/aiolifx-effects/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    pname = "aiolifx_effects";
> +    sha256 = "cb4ac52deeb220783fc6449251cf40833fcffa28648270be64b1b3e83e06b503";
> +  };
> +
> +  # tests are not implemented
> +  doCheck = false;
> +
> +  disabled = !isPy3k

sorry for being such a drag... I missed this during all my rebasing...
