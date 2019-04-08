From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minidlna: Allow more configuration options
Date: Mon, 08 Apr 2019 09:01:34 +0000
Message-ID: <57036.rc272946593@nixpkgs.nixlore.dev>
In-Reply-To: <57036.rc272852772@nixpkgs.nixlore.dev>
References: <57036@nixpkgs.nixlore.dev> <57036.rc272852772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57036#discussion_r272946593
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
> @@ -36,6 +36,36 @@ in
> [...]
> +      type = types.str;
> +      default = ".";
> +      example = "B";
> +      description =
> +        ''
> +            Use a different container as the root of the directory tree presented
> +            to clients. The possible values are:
> +            ,* "." - standard container

No idea, i pasted as is from minidlna's documentation.
Will simplify this.
