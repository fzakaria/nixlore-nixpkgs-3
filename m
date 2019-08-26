From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magnetico: init package and service
Date: Mon, 26 Aug 2019 09:18:51 +0000
Message-ID: <64738.rc317521438@nixpkgs.nixlore.dev>
In-Reply-To: <64738@nixpkgs.nixlore.dev>
References: <64738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64738#discussion_r317521438
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/magnetico.nix b/nixos/modules/services/networking/magnetico.nix
> @@ -0,0 +1,211 @@
> [...]
> +        }
> +      '';
> +      description = ''
> +        The credentials to access the web interface, in case authentication is
> +        enabled, in the format <literal>username:hash</literal>. If unset no
> +        authentication will be required.
> +
> +        Usernames must start with a lowecase ([a-z]) ASCII character, might

```suggestion
        Usernames must start with a lowercase ([a-z]) ASCII character, might
```
