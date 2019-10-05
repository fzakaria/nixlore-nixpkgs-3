From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cipher: init at 2.0.0
Date: Sat, 05 Oct 2019 11:37:47 +0000
Message-ID: <70386.rc331743844@nixpkgs.nixlore.dev>
In-Reply-To: <70386.patch.10b433ecffa2@nixpkgs.nixlore.dev>
References: <70386@nixpkgs.nixlore.dev> <70386.patch.10b433ecffa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70386#discussion_r331743844
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cipher/default.nix b/pkgs/applications/misc/cipher/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple application for encoding and decoding text";
> +    homepage = "https://github.com/arshubham/cipher";
> +    maintainers = with maintainers; [ kjuvi ] ++ pantheon.maintainers;
> +    platforms = platforms.linux;
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

https://github.com/arshubham/cipher/blob/master/src/Application.vala#L7
