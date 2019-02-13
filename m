From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add lifx component dependencies
Date: Wed, 13 Feb 2019 19:12:38 +0000
Message-ID: <55658.rc256545764@nixpkgs.nixlore.dev>
In-Reply-To: <55658.rc256094794@nixpkgs.nixlore.dev>
References: <55658@nixpkgs.nixlore.dev> <55658.rc256094794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55658#discussion_r256545764
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiolifx/default.nix b/pkgs/development/python-modules/aiolifx/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  nativeBuildInputs = [ ];
> +  propagatedBuildInputs = [ bitstring ifaddr ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://github.com/frawau/aiolifx";
> +    license = licenses.mit;
> +    description = "API for local communication with LIFX devices over a LAN with asyncio.";

should I add myself to the maintainers in a separate (first) commit ?
