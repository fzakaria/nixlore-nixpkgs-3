From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opl3bankeditor, opn2bankeditor: init
Date: Sun, 10 Feb 2019 16:11:44 +0000
Message-ID: <53662.rc255343865@nixpkgs.nixlore.dev>
In-Reply-To: <53662.patch.1cb728d4afa7@nixpkgs.nixlore.dev>
References: <53662@nixpkgs.nixlore.dev> <53662.patch.1cb728d4afa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53662#discussion_r255343865
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/opl3bankeditor/opn2bankeditor.nix b/pkgs/tools/audio/opl3bankeditor/opn2bankeditor.nix
> @@ -0,0 +1,18 @@
> [...]
> +
> +opl3bankeditor.overrideAttrs (oldAttrs: rec {
> +  version = "1.3-beta";
> +  name = "OPN2BankEditor-v${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "Wohlstand";
> +    repo = "OPN2BankEditor";

`repo = pname;`
