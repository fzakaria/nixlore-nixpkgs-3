From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjas2: init at 0.2.0
Date: Sun, 19 Apr 2020 12:26:49 +0000
Message-ID: <84302.rc410893123@nixpkgs.nixlore.dev>
In-Reply-To: <84302.rc406308663@nixpkgs.nixlore.dev>
References: <84302@nixpkgs.nixlore.dev> <84302.rc406308663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84302#discussion_r410893123
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ninjas2/default.nix b/pkgs/applications/audio/ninjas2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  mkdir -p $out/bin
> +  cp bin/ninjas2 $out/bin
> +  '';
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/clearly-broken-software/ninjas2;

Done, thanks!
