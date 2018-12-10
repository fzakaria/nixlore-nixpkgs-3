From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.robotframework-selenium2library: 1.6.0 -> 3.0.0
Date: Mon, 10 Dec 2018 01:59:20 +0000
Message-ID: <51731.rc240067957@nixpkgs.nixlore.dev>
In-Reply-To: <51731.rc240031261@nixpkgs.nixlore.dev>
References: <51731@nixpkgs.nixlore.dev> <51731.rc240031261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51731#discussion_r240067957
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mockito/default.nix b/pkgs/development/python-modules/mockito/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  checkInputs = [ pytest numpy ];
> +
> +  checkPhase = ''
> +    pytest
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Spying framework";

I'm personally inclined to use the description used by the project itself, but I can change it if you prefer it
