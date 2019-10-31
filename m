From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: init at 0.0.1
Date: Thu, 31 Oct 2019 13:39:16 +0000
Message-ID: <65362.rc341140026@nixpkgs.nixlore.dev>
In-Reply-To: <65362@nixpkgs.nixlore.dev>
References: <65362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65362#discussion_r341140026
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/calls/default.nix b/pkgs/applications/radio/calls/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = "4b4cfa04266ebbe2f3da5abd9624ea07aa159fea";
> +    sha256 = "0qvnddjpkh6gsywzdi24lmjlbwi0q54m1xa6hiaf1ch1j7kcv8fr";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson ninja pkgconfig libhandy modemmanager desktop-file-utils
> +  ];
> +  buildInputs = [ libhandy gnome3.gsound gtk3 gnome3.libpeas gom libxml2 evolution_data_server ];

```suggestion
  buildInputs = [ libhandy gsound gtk3 libpeas gom libxml2 evolution-data-server ];
```

old aliases
