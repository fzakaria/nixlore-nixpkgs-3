From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uberwriter: init at 2019-11-29 (and update dependency pypandoc to unstable)
Date: Tue, 17 Dec 2019 22:44:09 +0000
Message-ID: <75840.rc359068822@nixpkgs.nixlore.dev>
In-Reply-To: <75840.patch.4988f6246fe0@nixpkgs.nixlore.dev>
References: <75840@nixpkgs.nixlore.dev> <75840.patch.4988f6246fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75840#discussion_r359068822
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/uberwriter/default.nix b/pkgs/applications/editors/uberwriter/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    owner  = pname;
> +    repo   = pname;
> +    rev    = "7606a55389f8516d9fed7927fa50ff8822ee9e38";
> +    sha256 = "0ky001vs9nfvqf05h4q7fl0n8vsgim59z22i66a8sw6bqipv62sg";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja cmake pkgconfig desktop-file-utils
> +    appstream-glib makeWrapper wrapGAppsHook ];

not used, from what I see
```suggestion
    appstream-glib wrapGAppsHook ];
```
