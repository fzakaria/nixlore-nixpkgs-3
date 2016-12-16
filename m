From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcrackzip: init at 1.0
Date: Fri, 16 Dec 2016 11:14:42 +0000
Message-ID: <21095.rc92794621@nixpkgs.nixlore.dev>
In-Reply-To: <21095.rc92786948@nixpkgs.nixlore.dev>
References: <21095@nixpkgs.nixlore.dev> <21095.rc92786948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21095#discussion_r92794621
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fcrackzip/default.nix b/pkgs/tools/security/fcrackzip/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "zip password cracker, similar to fzc, zipcrack and others";
> +    homepage = http://oldhome.schmorp.de/marc/fcrackzip.html;
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ nico202 ];
> +    platforms = with platforms; unix;
> +    priority = 10;

Should I rename zipinfo to fcrackzip-zipinfo instead?
