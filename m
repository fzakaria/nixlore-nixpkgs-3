From: "whohoho" <whohoho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mididings package
Date: Thu, 22 Nov 2018 03:06:35 +0000
Message-ID: <50898.rc235590826@nixpkgs.nixlore.dev>
In-Reply-To: <50898.rc235568396@nixpkgs.nixlore.dev>
References: <50898@nixpkgs.nixlore.dev> <50898.rc235568396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50898#discussion_r235590826
X-GitHub-Login: whohoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mididings/default.nix b/pkgs/development/python-modules/mididings/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  #checkPhase = ''
> +  #  echo check
> +  #'';
> +
> +  meta = {
> +    description = "midi router";
> +    homepage = https://github.com/dsacre/mididings;
> +    license = lib.licenses.gpl3;

i put myself as the maintainer
