From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chili sddm theme
Date: Wed, 25 Nov 2020 21:52:07 +0000
Message-ID: <59016.rc530660267@nixpkgs.nixlore.dev>
In-Reply-To: <59016.patch.77698567dbc6@nixpkgs.nixlore.dev>
References: <59016@nixpkgs.nixlore.dev> <59016.patch.77698567dbc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59016#discussion_r530660267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/chili/chili.nix b/pkgs/data/themes/chili/chili.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = with stdenv.lib; {
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ mschneider ];
> +    homepage = https://github.com/MarianArlt/sddm-chili;
> +    description = "The chili login theme for SDDM";
> +    longDescription = ''
> +      Chili is hot, just like a real chili! Spice up the login experience for your users, your family and yourself. Chili reduces all the clutter and leaves you with a clean, easy to use, login interface with a modern yet classy touch.
> +    '';

```suggestion
    description = "The chili login theme for SDDM";
    longDescription = ''
      Chili is hot, just like a real chili! Spice up the login experience for your users, your family and yourself. Chili reduces all the clutter and leaves you with a clean, easy to use, login interface with a modern yet classy touch.
    homepage = https://github.com/MarianArlt/sddm-chili;
    license = licenses.gpl3;
    maintainers = with maintainers; [ mschneider ];
    '';
```
