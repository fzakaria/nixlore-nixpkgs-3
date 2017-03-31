From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.1.0 -> 2.2.0
Date: Fri, 31 Mar 2017 01:34:15 +0000
Message-ID: <22710.rc109073207@nixpkgs.nixlore.dev>
In-Reply-To: <22710.rc108826270@nixpkgs.nixlore.dev>
References: <22710@nixpkgs.nixlore.dev> <22710.rc108826270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22710#discussion_r109073207
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
> @@ -1,26 +1,28 @@
> [...]
>  
> -  propagatedBuildInputs = [
> -    qtbase
> -    qtmultimedia
> -    libopenshot
> -  ];
> +  propagatedBuildInputs =
> +  [ libopenshot ];

Yes, I have changed to reflect this.
