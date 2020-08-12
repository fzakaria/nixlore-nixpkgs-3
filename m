From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Wed, 12 Aug 2020 21:36:59 +0000
Message-ID: <82743.rc469561168@nixpkgs.nixlore.dev>
In-Reply-To: <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r469561168
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.xml b/nixos/doc/manual/development/settings-options.xml
> @@ -167,13 +167,50 @@ in {
> [...]
> +        Which port this service should listen on.
> +      '';
> +    };
> +
> +  };
> +  default = {};
> +  description = ''
> +    Configuration for foo, see

```suggestion
    Configuration for Foo. See
```

Nitpick: Here we need the "human" name of the software, so use title case "Foo" to illustrate that.
