From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add packages for suricata
Date: Wed, 17 Jan 2018 06:58:00 +0000
Message-ID: <33886.rc161969055@nixpkgs.nixlore.dev>
In-Reply-To: <33886.patch.ca243391b55b@nixpkgs.nixlore.dev>
References: <33886@nixpkgs.nixlore.dev> <33886.patch.ca243391b55b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33886#discussion_r161969055
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprelude/default.nix b/pkgs/development/libraries/libprelude/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, lua
> +, perl
> +, python
> +, ruby
> +, swig
> +}:
> +
> +let

Empty `let`
