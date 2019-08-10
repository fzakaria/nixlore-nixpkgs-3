From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing: 1.1.4 -> 1.2.1
Date: Sat, 10 Aug 2019 14:33:29 +0000
Message-ID: <66375.rc312704856@nixpkgs.nixlore.dev>
In-Reply-To: <66375.patch.fd397919368f@nixpkgs.nixlore.dev>
References: <66375@nixpkgs.nixlore.dev> <66375.patch.fd397919368f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66375#discussion_r312704856
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/deps.nix b/pkgs/applications/networking/syncthing/deps.nix
> @@ -9,6 +9,15 @@
>        sha256 = "1accmpl1llk16a19nlyy991fqrgfay6l53gb64hgmdfmqljdvbk7";
>      };
>    }
> +  {

I guess you can remove this file now, since it's no longer needed
