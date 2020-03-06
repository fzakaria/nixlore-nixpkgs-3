From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] specialisation: replace nesting with named configurations
Date: Fri, 06 Mar 2020 21:18:14 +0000
Message-ID: <81848.rc389148787@nixpkgs.nixlore.dev>
In-Reply-To: <81848.rc388939463@nixpkgs.nixlore.dev>
References: <81848@nixpkgs.nixlore.dev> <81848.rc388939463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81848#discussion_r389148787
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -72,6 +72,38 @@
> [...]
> +
> +<programlisting>{
> +specialisation.example-sub-configuration = {
> +  inheritParentConfig = false;
> +  configuration = {
> +    ...
> +  };
> +};</programlisting>

Fixed up, good catch :)
