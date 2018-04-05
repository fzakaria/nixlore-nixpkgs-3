From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsibreak: init at 0.12.8
Date: Thu, 05 Apr 2018 10:00:12 +0000
Message-ID: <38340.rc179410614@nixpkgs.nixlore.dev>
In-Reply-To: <38340.rc179222167@nixpkgs.nixlore.dev>
References: <38340@nixpkgs.nixlore.dev> <38340.rc179222167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38340#discussion_r179410614
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rsibreak/default.nix b/pkgs/applications/misc/rsibreak/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  name = "rsibreak-${version}${revision}";
> +
> +  src = fetchurl {
> +    url = "https://download.kde.org/stable/${pname}/${version}/${name}.tar.xz";
> +    sha256 = "1qn9xdjx9zzw47jsj7f4nkqmrangfhdgafm2jxm7cm6z6kcvzr28";
> +  };
> +
> +  meta = with lib; {

done
