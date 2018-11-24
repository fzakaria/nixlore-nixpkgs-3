From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modularity: Document the ability to use non-files in imports
Date: Sat, 24 Nov 2018 16:29:11 +0000
Message-ID: <50503.rc236047086@nixpkgs.nixlore.dev>
In-Reply-To: <50503.patch.9c1a6e6b7d9a@nixpkgs.nixlore.dev>
References: <50503@nixpkgs.nixlore.dev> <50503.patch.9c1a6e6b7d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50503#discussion_r236047086
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/modularity.xml b/nixos/doc/manual/configuration/modularity.xml
> @@ -127,4 +127,23 @@ nix-repl> map (x: x.hostName) config.<xref linkend="opt-services.httpd.virtualHo
>  [ "example.org" "example.gov" ]
>  </screen>
>   </para>
> +
> + <para>
> +   While abstracting your configuration, you may find it useful to generate
> +   modules using code, instead of writing files. This is also an option; the

```suggestion
   modules using code, instead of writing files. The example
```
