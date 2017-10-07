From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biboumi: init at 6.1
Date: Sat, 07 Oct 2017 20:56:47 +0000
Message-ID: <30193.rc143340423@nixpkgs.nixlore.dev>
In-Reply-To: <30193.rc143332729@nixpkgs.nixlore.dev>
References: <30193@nixpkgs.nixlore.dev> <30193.rc143332729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30193#discussion_r143340423
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/biboumi/default.nix b/pkgs/servers/xmpp/biboumi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Modern XMPP IRC gateway";
> +    platforms = platforms.unix;
> +    homepage = https://lab.louiz.org/louiz/biboumi;
> +    license = licenses.zlib;

Yes and also take a look at `lib/maintainers.nix`
