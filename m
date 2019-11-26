From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Webtorrent source build
Date: Tue, 26 Nov 2019 00:33:33 +0000
Message-ID: <74056.rc350492049@nixpkgs.nixlore.dev>
In-Reply-To: <74056.patch.c582092226f9@nixpkgs.nixlore.dev>
References: <74056@nixpkgs.nixlore.dev> <74056.patch.c582092226f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74056#discussion_r350492049
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/webtorrent_desktop/node-packages.nix b/pkgs/applications/video/webtorrent_desktop/node-packages.nix
> @@ -0,0 +1,4386 @@
> [...]
> +      version = "2.1.0";
> +      src = fetchurl {
> +        url = "https://registry.npmjs.org/load-ip-set/-/load-ip-set-2.1.0.tgz";
> +        sha512 = "taz7U6B+F7Zq90dfIKwqsB1CrFKelSEmMGC68OUqem8Cgd1QZygQBYb2Fk9i6muBSfH4xwF/Pjt4KKlAdOyWZw==";
> +      };
> +    };
> +    "load-json-file-1.1.0" = {
> +      name = "load-jso

This is wrong. Let me check how to embed the fetch source here.
