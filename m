From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initial vdr plugin xineliboutput-2.1.0
Date: Mon, 17 Jun 2019 16:51:36 +0000
Message-ID: <63113.rc294392621@nixpkgs.nixlore.dev>
In-Reply-To: <63113.rc293907725@nixpkgs.nixlore.dev>
References: <63113@nixpkgs.nixlore.dev> <63113.rc293907725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63113#discussion_r294392621
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/xineliboutput/default.nix b/pkgs/applications/video/vdr/xineliboutput/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      name = "src.tgz";
> +      url = "https://sourceforge.net/projects/xineliboutput/files/xineliboutput/${name}/${name}.tgz/download";
> +      sha256 = "6af99450ad0792bd646c6f4058f6e49541aab8ba3a10e131f82752f4d5ed19de";
> +    };
> +
> +    configurePhase = ''
> +      ./configure
> +      sed -i config.mak \

Thanks, again a new flag learned!
