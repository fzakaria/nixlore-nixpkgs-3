From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _3mux: 0.2.0 -> 1.0.1
Date: Thu, 28 May 2020 07:50:39 +0000
Message-ID: <86309.rc431646384@nixpkgs.nixlore.dev>
In-Reply-To: <86309.patch.f0a932979b08@nixpkgs.nixlore.dev>
References: <86309@nixpkgs.nixlore.dev> <86309.patch.f0a932979b08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86309#discussion_r431646384
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/3mux/default.nix b/pkgs/tools/misc/3mux/default.nix
> @@ -2,23 +2,27 @@
> [...]
>  
>    meta = with stdenv.lib; {
>      description = "Terminal multiplexer inspired by i3";
>      homepage = "https://github.com/aaronjanse/3mux";
>      license = licenses.mit;
>      maintainers = with maintainers; [ aaronjanse filalex77 ];
> -    # TODO: fix modules build on darwin
> -    broken = stdenv.isDarwin;

Looks like this is still broken on macOS itself.
