From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passh: init at 2020-03-18
Date: Thu, 19 Mar 2020 03:39:47 +0000
Message-ID: <82289.rc394773961@nixpkgs.nixlore.dev>
In-Reply-To: <82289.rc394769813@nixpkgs.nixlore.dev>
References: <82289@nixpkgs.nixlore.dev> <82289.rc394769813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82289#discussion_r394773961
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/passh/default.nix b/pkgs/tools/networking/passh/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "passh";
> +  version = "2020-03-18";
> +
> +  src = fetchFromGitHub {
> +    owner = "clarkwang";
> +    repo = pname;
> +    rev = "7112e667fc9e65f41c384f89ff6938d23e86826c";
> +    sha256 = "0000000000000000000000000000000000000000000000000000";

Ok now it's good I promise
