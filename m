From: "kayhide" <kayhide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zplug: init at 2.4.2.
Date: Sun, 08 Sep 2019 03:21:07 +0000
Message-ID: <66508.rc321990156@nixpkgs.nixlore.dev>
In-Reply-To: <66508.rc319922694@nixpkgs.nixlore.dev>
References: <66508@nixpkgs.nixlore.dev> <66508.rc319922694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66508#discussion_r321990156
X-GitHub-Login: kayhide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zplug/default.nix b/pkgs/shells/zsh/zplug/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "zplug";
> +    rev = version;
> +    sha256 = "0hci1pbs3k5icwfyfw5pzcgigbh9vavprxxvakg1xm19n8zb61b3";
> +  };
> +
> +  phases = "installPhase";
> +
> +  installPhase = ''

Got it!
