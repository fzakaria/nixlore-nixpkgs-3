From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej-bin: init at 414
Date: Sun, 28 Apr 2019 14:55:58 +0000
Message-ID: <59718.rc279198426@nixpkgs.nixlore.dev>
In-Reply-To: <59718.patch.c4d895e304c1@nixpkgs.nixlore.dev>
References: <59718@nixpkgs.nixlore.dev> <59718.patch.c4d895e304c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59718#discussion_r279198426
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej-bin/default.nix b/pkgs/applications/editors/bluej-bin/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      --add-flags "-Djavafx.embed.singleThread=true -Dawt.useSystemAAFontSettings=on -Xmx512M -cp \"$out/share/bluej/bluej.jar:${jetbrains.jdk}/lib/tools.jar\" bluej.Boot"
> +  '';
> +
> +  buildInputs = [ makeWrapper unzip ];
> +
> +  meta = {
> +    description = "A simple integrated development environment for Java";
> +    homepage = "https://www.bluej.org/";

Quoting not required here
