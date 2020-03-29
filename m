From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.roku: init at v4.1
Date: Sun, 29 Mar 2020 11:46:11 +0000
Message-ID: <83582.rc399785900@nixpkgs.nixlore.dev>
In-Reply-To: <83582.rc399721964@nixpkgs.nixlore.dev>
References: <83582@nixpkgs.nixlore.dev> <83582.rc399721964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83582#discussion_r399785900
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/.gitignore b/pkgs/servers/home-assistant/.gitignore
> @@ -0,0 +1 @@
> +.mypy_cache/

We have some mypy stuff now in nixpkgs. Maybe we can also add it to the global .gitignore.
