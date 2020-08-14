From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Fri, 14 Aug 2020 20:54:08 +0000
Message-ID: <82743.rc470860285@nixpkgs.nixlore.dev>
In-Reply-To: <82743.rc469706992@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.rc469706992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r470860285
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/freeform-modules.xml b/nixos/doc/manual/development/freeform-modules.xml
> @@ -0,0 +1,69 @@
> [...]
> +  <para>
> +   The following shows a submodule assigning a freeform type that allows arbitrary attributes with <literal>str</literal> values below <literal>settings</literal>, but also declares an option for the <literal>settings.port</literal> attribute to have it type-checked and assign a default value.
> +  </para>
> + <programlisting>
> +{ lib, config, ... }: {
> +
> +  options.settings = lib.mkOption {
> +    default = {};

I added a reference to that example.
