From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir-standard-fonts: init at d36727d
Date: Sat, 30 Mar 2019 23:46:17 +0000
Message-ID: <57943.rc270645250@nixpkgs.nixlore.dev>
In-Reply-To: <57943.rc270644990@nixpkgs.nixlore.dev>
References: <57943@nixpkgs.nixlore.dev> <57943.rc270644990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57943#discussion_r270645250
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ir-standard-fonts/default.nix b/pkgs/data/fonts/ir-standard-fonts/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    mkdir -p $out/share/fonts/ir-standard-fonts
> +    cp -v $( find . -name '*.ttf') $out/share/fonts/ir-standard-fonts
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/morealaz/ir-standard-fonts;
> +    description = "Iran Supreme Council of Information and Communication Technology (SCICT) standard Persian fonts series.";
> +    license = licenses.unlicense;

To add, the `unlicense` license is a specific license, [its name being Unlicense](https://unlicense.org/). It is not equivalent to *uknown*.
