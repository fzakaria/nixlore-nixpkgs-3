From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Rambox and Franz messengers
Date: Mon, 03 Oct 2016 14:49:55 +0000
Message-ID: <19197.rc81565755@nixpkgs.nixlore.dev>
In-Reply-To: <19197.rc81555283@nixpkgs.nixlore.dev>
References: <19197@nixpkgs.nixlore.dev> <19197.rc81555283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19197#discussion_r81565755
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    ln -s $out/share/rambox/Rambox $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Free and Open Source messaging and emailing app that combines common web applications into one";
> +    homepage = http://rambox.pro;
> +    license = licenses.mit;
> +    platforms = ["x86_64-linux"];

same regarding `hydraPlatforms` go here.
