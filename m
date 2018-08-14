From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Adding new package: Wavebox
Date: Tue, 14 Aug 2018 15:19:57 +0000
Message-ID: <45021.rc209993585@nixpkgs.nixlore.dev>
In-Reply-To: <45021.rc209989131@nixpkgs.nixlore.dev>
References: <45021@nixpkgs.nixlore.dev> <45021.rc209989131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45021#discussion_r209993585
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Wavebox messaging application";
> +    homepage = https://wavebox.io;
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ rawkode ];
> +    platforms = ["x86_64-linux"];
> +    hydraPlatforms = [];

I'm new to making NixOS packages. I was taking inspiration from:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/franz/default.nix
