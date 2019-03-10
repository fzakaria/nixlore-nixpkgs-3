From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wallabag: init
Date: Sun, 10 Mar 2019 00:41:59 +0000
Message-ID: <54863.rc264019610@nixpkgs.nixlore.dev>
In-Reply-To: <54863.patch.3091fa64c375@nixpkgs.nixlore.dev>
References: <54863@nixpkgs.nixlore.dev> <54863.patch.3091fa64c375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54863#discussion_r264019610
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -208,6 +208,7 @@ in
>    upnp = handleTest ./upnp.nix {};
>    vault = handleTest ./vault.nix {};
>    virtualbox = handleTestOn ["x86_64-linux"] ./virtualbox.nix {};
> +  wallabag = handleTestOn ["x86_64-linux"]  ./wallabag.nix {};

Does wallabag work only on `x86_64-linux`?
