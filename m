From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspice: init at 1.4.3
Date: Sat, 08 Aug 2020 23:12:54 +0000
Message-ID: <88688.rc467513534@nixpkgs.nixlore.dev>
In-Reply-To: <88688@nixpkgs.nixlore.dev>
References: <88688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88688#discussion_r467513534
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
> @@ -4,11 +4,11 @@
> [...]
>    pname = "requests";
> -  version = "2.22.0";
> +  version = "2.23.0";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "11e007a8a2aa0323f5a921e9e6a2d7e4e67d9877e85773fba9ba6419025cbeb4";
> +    sha256 = "1rhpg0jb08v0gd7f19jjiwlcdnxpmqi1fhvw7r4s9avddi4kvx5k";

drop this commit, it's causing all the rebuilds. master is already on 2.23
