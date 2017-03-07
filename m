From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: init at 2.1.0
Date: Tue, 07 Mar 2017 00:39:53 +0000
Message-ID: <23459.rc104562457@nixpkgs.nixlore.dev>
In-Reply-To: <23459.patch.0aa29fa4d8a8@nixpkgs.nixlore.dev>
References: <23459@nixpkgs.nixlore.dev> <23459.patch.0aa29fa4d8a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23459#discussion_r104562457
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    mkdir "$out/bin"
> +    ln -s "$out/opt/gitkraken/gitkraken" "$out/bin/gitkraken"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.gitkraken.com/;
> +    description = "The downright luxurious and most popular Git client for Windows, Mac & Linux";
> +    license = licenses.unfreeRedistributable;

I don't think the license allows us to redistribute.
