From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-whatsapp: 2019-09-03 -> 2019-11-17
Date: Fri, 29 Nov 2019 18:03:12 +0000
Message-ID: <74646.rc352218759@nixpkgs.nixlore.dev>
In-Reply-To: <74646.patch.70a578218836@nixpkgs.nixlore.dev>
References: <74646@nixpkgs.nixlore.dev> <74646.patch.70a578218836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74646#discussion_r352218759
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-whatsapp/default.nix b/pkgs/servers/mautrix-whatsapp/default.nix
> @@ -1,17 +1,19 @@
>  { stdenv, buildGoModule, fetchFromGitHub }:
>  
>  buildGoModule {
> -  pname = "mautrix-unstable";
> -  version = "2019-09-03";
> +  pname = "mautrix-whatsapp-unstable";
> +  version = "2019-11-17";

```
  pname = "mautrix-whatsapp";
  version = "unstable-2019-11-17";
```
