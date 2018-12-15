From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gif for cli
Date: Sat, 15 Dec 2018 10:57:58 +0000
Message-ID: <52201.rc241945982@nixpkgs.nixlore.dev>
In-Reply-To: <52201.patch.cf97a0372f50@nixpkgs.nixlore.dev>
References: <52201@nixpkgs.nixlore.dev> <52201.patch.cf97a0372f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52201#discussion_r241945982
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gif-for-cli/default.nix b/pkgs/tools/misc/gif-for-cli/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  propagatedBuildInputs = [ python3Packages.pillow python3Packages.requests python3Packages.x256 ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/google/gif-for-cli;
> +    description = "Takes in a GIF, short video, or a query to the Tenor GIF API and converts it to animated ASCII art.";
> +    license = licenses.apache2;
> +    maintainers = with maintainers; [ scriptkiddi ];
> +    platforms = platforms.linux;

Is this really only for Linux?
