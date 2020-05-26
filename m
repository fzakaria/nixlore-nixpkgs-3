From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Tue, 26 May 2020 23:32:23 +0000
Message-ID: <88950.rc430763019@nixpkgs.nixlore.dev>
In-Reply-To: <88950.rc430717725@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev> <88950.rc430717725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r430763019
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18634,6 +18634,8 @@ in
>  
>    ardour = callPackage ../applications/audio/ardour { };
>  
> +  ardour5 = callPackage ../applications/audio/ardour/ardour5.nix { };

OK, done, thanks.
