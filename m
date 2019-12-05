From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] statserial: init at 1.1
Date: Thu, 05 Dec 2019 15:34:53 +0000
Message-ID: <74791.rc354383297@nixpkgs.nixlore.dev>
In-Reply-To: <74791.r327641371@nixpkgs.nixlore.dev>
References: <74791@nixpkgs.nixlore.dev> <74791.r327641371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74791#discussion_r354383297
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/statserial/default.nix b/pkgs/tools/misc/statserial/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  cp statserial $out/bin
> +
> +  mkdir -p $out/share/man/man1
> +  cp statserial.1 $out/share/man/man1
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://sites.google.com/site/tranter/software;

Please quote the URL https://github.com/NixOS/rfcs/pull/45
