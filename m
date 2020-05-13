From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_[20.03]_inkscape:_0.92.4_=E2=86=92_0.92.5?=
Date: Wed, 13 May 2020 08:16:38 +0000
Message-ID: <86952.rc424255601@nixpkgs.nixlore.dev>
In-Reply-To: <86952.rc424150403@nixpkgs.nixlore.dev>
References: <86952@nixpkgs.nixlore.dev> <86952.rc424150403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86952#discussion_r424255601
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -82,9 +120,10 @@ stdenv.mkDerivation rec {
> [...]
>  
>    meta = with stdenv.lib; {
> -    license = "GPL";
> -    homepage = https://www.inkscape.org;
>      description = "Vector graphics editor";
> +    homepage = "https://www.inkscape.org";
> +    license = licenses.gpl3Plus;
> +    maintainers = [ maintainers.jtojnar ];

Done. Thanks.
