From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi-cli: Init at 1.1.1
Date: Sat, 24 Nov 2018 14:11:11 +0000
Message-ID: <50892.rc236043546@nixpkgs.nixlore.dev>
In-Reply-To: <50892.rc236014721@nixpkgs.nixlore.dev>
References: <50892@nixpkgs.nixlore.dev> <50892.rc236014721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50892#discussion_r236043546
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-cli/default.nix b/pkgs/applications/video/kodi-cli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "nawar";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0f9wdq2fg8hlpk3qbjfkb3imprxkvdrhxfkcvr3dwfma0j2yfwam";
> +  };
> +
> +
> +  buildInputs = [ makeWrapper ];

Oh, yeah. I always confuse those.
