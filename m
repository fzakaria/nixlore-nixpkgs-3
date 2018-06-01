From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes doc auto-formatting oopsies
Date: Fri, 01 Jun 2018 13:42:17 +0000
Message-ID: <41342.rc192399557@nixpkgs.nixlore.dev>
In-Reply-To: <41342.patch.6bf54191fb3a@nixpkgs.nixlore.dev>
References: <41342@nixpkgs.nixlore.dev> <41342.patch.6bf54191fb3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41342#discussion_r192399557
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -827,7 +855,9 @@ passthru = {
>        </listitem>
>       </varlistentry>
>       <varlistentry>
> -      <term>Directories in the Nix store</term>
> +      <term>
> +       Directories in the Nix store
> +      </term>

The above three shouldn't be terms
