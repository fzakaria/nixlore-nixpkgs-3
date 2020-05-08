From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Fri, 08 May 2020 16:28:30 +0000
Message-ID: <70754.rc422240399@nixpkgs.nixlore.dev>
In-Reply-To: <70754.patch.c39bbf4d3403@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.patch.c39bbf4d3403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r422240399
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/signond/default.nix b/pkgs/development/libraries/signond/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "A D-Bus service which performs user authentication on behalf of its clients.";
> +    homepage = https://gitlab.com/accounts-sso/signond;
> +    platforms = platforms.linux;
> +    license = with licenses; [
> +      lgpl21
> +    ];

```suggestion
    license = with licenses; [ lgpl21 ];
```
