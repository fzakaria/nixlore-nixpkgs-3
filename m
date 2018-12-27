From: "Ameliorate" <Ameliorate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmfd: init at 1.1.3
Date: Thu, 27 Dec 2018 01:42:34 +0000
Message-ID: <52948.rc244069034@nixpkgs.nixlore.dev>
In-Reply-To: <52948.rc244068729@nixpkgs.nixlore.dev>
References: <52948@nixpkgs.nixlore.dev> <52948.rc244068729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52948#discussion_r244069034
X-GitHub-Login: Ameliorate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nmfd/default.nix b/pkgs/tools/misc/nmfd/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Ameliorate";
> +    repo = "nmfd";
> +    rev = "v${version}";
> +    sha256 = "1gk3kz9m8547yn9w7cr4a3nlg5pq7z86mksv2ayrmvcicm6m0ifc";
> +  };
> +
> +  makeFlags = [ "INSTALL_PATH=$(out)/bin/" "MANUAL_PATH=$(out)" ];

Thanks, I couldn't figure out how to make manfiles work.
