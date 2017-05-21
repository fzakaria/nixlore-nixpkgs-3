From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enzyme: init at 0.4.1
Date: Sun, 21 May 2017 08:24:41 +0000
Message-ID: <25883.rc117626415@nixpkgs.nixlore.dev>
In-Reply-To: <25883.patch.d501166f31fb@nixpkgs.nixlore.dev>
References: <25883@nixpkgs.nixlore.dev> <25883.patch.d501166f31fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25883#discussion_r117626415
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6471,6 +6471,25 @@ in {
>      propagatedBuildInputs = with self; [ configparser ];
>    };
>  
> +  enzyme = buildPythonPackage rec {

same here regarding https://github.com/nixos-users/wiki/wiki/Python-libraries
