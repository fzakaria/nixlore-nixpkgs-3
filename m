From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] line-awesome: init at 1.3.0
Date: Sat, 04 Apr 2020 13:39:43 +0000
Message-ID: <83537.rc403471261@nixpkgs.nixlore.dev>
In-Reply-To: <83537.patch.8930a67d1919@nixpkgs.nixlore.dev>
References: <83537@nixpkgs.nixlore.dev> <83537.patch.8930a67d1919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83537#discussion_r403471261
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/line-awesome/default.nix b/pkgs/data/fonts/line-awesome/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    unzip -j $downloadedFile ${version}/fonts/\*.woff -d $out/share/fonts/woff
> +    unzip -j $downloadedFile ${version}/fonts/\*.woff2 -d $out/share/fonts/woff2
> +  '';
> +
> +  meta = with lib; {
> +    description = "Line Awesome - Replace Font Awesome with modern line icons";
> +    longDescription = ''
> +      Line Awesome - Replace Font Awesome with modern line icons

No need to repeat the short description.
