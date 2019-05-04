From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej-bin: init at 414
Date: Sat, 04 May 2019 03:51:42 +0000
Message-ID: <59718.rc280968073@nixpkgs.nixlore.dev>
In-Reply-To: <59718.rc279198426@nixpkgs.nixlore.dev>
References: <59718@nixpkgs.nixlore.dev> <59718.rc279198426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59718#discussion_r280968073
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

So foot in my mouth on this one... Apparently quoting urls will become mandatory and is the recommended way. I'm sorry. Please ignore this comment!
