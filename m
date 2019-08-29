From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtpass: 1.2.3 -> 1.3.0
Date: Thu, 29 Aug 2019 04:04:09 +0000
Message-ID: <67660.rc318877809@nixpkgs.nixlore.dev>
In-Reply-To: <67660.patch.8de860b60d0d@nixpkgs.nixlore.dev>
References: <67660@nixpkgs.nixlore.dev> <67660.patch.8de860b60d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67660#discussion_r318877809
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qtpass/default.nix b/pkgs/applications/misc/qtpass/default.nix
> @@ -1,26 +1,35 @@
> [...]
>      rev    = "v${version}";
> -    sha256 = "1vfhfyccrxq9snyvayqfzm5rqik8ny2gysyv7nipc91kvhq3bhky";
> +    sha256 = "0v3ca4fdjk6l24vc9wlc0i7r6fdj85kjmnb7jvicd3f8xi9mvhnv";
>    };
>  
>    buildInputs = [ git gnupg pass qtbase qtsvg qttools ];
>  
>    nativeBuildInputs = [ makeWrapper qmake ];

```suggestion
  nativeBuildInputs = [ qmake ];
```
