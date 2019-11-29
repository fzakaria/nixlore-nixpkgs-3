From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boxes: init at 1.3
Date: Fri, 29 Nov 2019 23:44:36 +0000
Message-ID: <74515.rc352256689@nixpkgs.nixlore.dev>
In-Reply-To: <74515.patch.b9b0493c5526@nixpkgs.nixlore.dev>
References: <74515@nixpkgs.nixlore.dev> <74515.patch.b9b0493c5526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74515#discussion_r352256689
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/boxes/default.nix b/pkgs/tools/text/boxes/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    cp boxes-config doc/boxes.1 $out/share
> +    cp src/boxes $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Command line ASCII boxes unlimited!";
> +    longDescription = ''
> +        Boxes is a command line filter program that draws ASCII art boxes around your input text.

very minorly
```suggestion
      Boxes is a command line filter program that draws ASCII art boxes around your input text.
```
