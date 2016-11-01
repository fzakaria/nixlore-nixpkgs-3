From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Tue, 01 Nov 2016 16:24:15 +0000
Message-ID: <18380.rc85964504@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85964504
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.xml b/nixos/doc/manual/development/option-declarations.xml
> @@ -65,4 +65,68 @@ options = {
> 
>  </para>
> 
> +<section xml:id="sec-option-declarations-eot"><title>Extended Option
> +    Types</title>

nit: I would replace `Extended` by `Extensible`, and do the same for all the references below as well.
`Extended` would apply to the result, not the property of a type.
