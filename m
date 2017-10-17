From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ltk: fix haskell-gi-overloading dependency
Date: Tue, 17 Oct 2017 20:14:40 +0000
Message-ID: <30462.rc145242525@nixpkgs.nixlore.dev>
In-Reply-To: <30462.patch.5df540bc05cd@nixpkgs.nixlore.dev>
References: <30462@nixpkgs.nixlore.dev> <30462.patch.5df540bc05cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30462#discussion_r145242525
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -978,4 +978,7 @@ self: super: {
>    # https://github.com/mgajda/json-autotype/issues/15
>    json-autotype = doJailbreak super.json-autotype;
>  
> +  # foo

foo?
