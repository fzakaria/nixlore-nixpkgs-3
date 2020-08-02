From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl2: build standard library as well
Date: Sun, 02 Aug 2020 06:04:26 +0000
Message-ID: <85903.rc464036460@nixpkgs.nixlore.dev>
In-Reply-To: <85903.rc464035021@nixpkgs.nixlore.dev>
References: <85903@nixpkgs.nixlore.dev> <85903.rc464035021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85903#discussion_r464036460
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9612,6 +9612,7 @@ in
>    ### DEVELOPMENT / INTERPRETERS
>  
>    acl2 = callPackage ../development/interpreters/acl2 { };
> +  acl2-minimal = callPackage ../development/interpreters/acl2 { certifyBooks = false; };

I would leave the decision to @7c6f434c if he wants to maintain to separate versions
