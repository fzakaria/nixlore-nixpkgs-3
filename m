From: "eskimor" <eskimor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-nix-serve: Add some hint on howto get valid signing keys.
Date: Wed, 20 Feb 2019 11:33:26 +0000
Message-ID: <56004.rc258442070@nixpkgs.nixlore.dev>
In-Reply-To: <56004.rc258164935@nixpkgs.nixlore.dev>
References: <56004@nixpkgs.nixlore.dev> <56004.rc258164935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56004#discussion_r258442070
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nix-serve.nix b/nixos/modules/services/networking/nix-serve.nix
> @@ -31,6 +31,9 @@ in
>          default = null;
>          description = ''
>            The path to the file used for signing derivation data.
> +          Generate with: nix-store --generate-binary-cache-key cache.example.com-1 nix-serve.sec nix-serve.pub

Hi Sarah! :-) Thanks for the review - fixed! - I am not sure what format stuff is supported in the description, but from reading other options I figured basic markdown should be available?
