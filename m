From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 12:15:31 +0000
Message-ID: <21150.rc92802070@nixpkgs.nixlore.dev>
In-Reply-To: <21150.rc92798905@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev> <21150.rc92798905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#discussion_r92802070
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgml/jade/default.nix b/pkgs/tools/text/sgml/jade/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  patches = [ patchsrc ];
> +
> +  enableParallelBuilding = true;
> +  buildInputs = [ gcc gzip gnum4 ];
> +
> +  preConfigure = ''

Oh, only now I have noticed that not all changes are yours! Still, are you okay with fixing those?
