From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Fri, 14 Aug 2020 20:39:25 +0000
Message-ID: <82743.rc470854745@nixpkgs.nixlore.dev>
In-Reply-To: <82743.rc469565661@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.rc469565661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r470854745
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.xml b/nixos/doc/manual/development/settings-options.xml
> @@ -167,13 +167,50 @@ in {
> [...]
> +    };
> +
> +  };
> +  default = {};
> +  description = ''
> +    Configuration for foo, see
> +    &lt;link xlink:href="https://example.com/docs/foo"/&gt;
> +    for supported values.

I see what you mean with adding something like this to `pkgs.formats`, but I think this could be done as a separate PR.
