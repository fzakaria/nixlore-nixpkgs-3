From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps3netsrv: init at 1.1.0
Date: Wed, 28 Sep 2016 20:57:43 +0000
Message-ID: <19035.rc81015518@nixpkgs.nixlore.dev>
In-Reply-To: <19035.rc81011685@nixpkgs.nixlore.dev>
References: <19035@nixpkgs.nixlore.dev> <19035.rc81011685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19035#discussion_r81015518
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ps3netsrv/default.nix b/pkgs/servers/ps3netsrv/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    cp ps3netsrv++ $out/bin
> +  '';
> +
> +  meta = {
> +    description = "C++ implementation of the ps3netsrv server";
> +    homepage = https://github.com/dirkvdb/ps3netsrv--;
> +    license = stdenv.lib.licenses.mit;
> +    platforms = stdenv.lib.platforms.linux;

unfortunately i have no way to test on these and therefore i have hesitated to add more platforms than i can test myself.

EDIT: changed to unix, hopefully it now works for OSX :)
