From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saml2aws: 2.10.0 -> 2.15.0
Date: Thu, 11 Jul 2019 06:04:16 +0000
Message-ID: <64468.rc302375278@nixpkgs.nixlore.dev>
In-Reply-To: <64468.rc301442017@nixpkgs.nixlore.dev>
References: <64468@nixpkgs.nixlore.dev> <64468.rc301442017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64468#discussion_r302375278
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/saml2aws/default.nix b/pkgs/tools/security/saml2aws/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoPackage rec {
>    name = "saml2aws-${version}";

and change the commit title to match nixpkgs guidlines, such as:
`saml2aws: X -> Y`
