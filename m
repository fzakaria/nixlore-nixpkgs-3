From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublimeMerge: init at 1058
Date: Wed, 26 Sep 2018 01:23:28 +0000
Message-ID: <47378.rc220402720@nixpkgs.nixlore.dev>
In-Reply-To: <47378.patch.8b8cf2453796@nixpkgs.nixlore.dev>
References: <47378@nixpkgs.nixlore.dev> <47378.patch.8b8cf2453796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47378#discussion_r220402720
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sublime-merge/common.nix b/pkgs/development/tools/sublime-merge/common.nix
> @@ -0,0 +1,90 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Meet a new Git client, from the makers of Sublime Text";
> +    homepage = https://www.sublimemerge.com/;
> +    maintainers = with maintainers; [ jonoabroad ];
> +    license = licenses.unfree;
> +    platforms = [ "x86_64-linux" "i686-linux" ];

There are only 64 bit binaries.
