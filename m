From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.m3u8: init at 0.5.2
Date: Thu, 28 Nov 2019 04:39:24 +0000
Message-ID: <74110.rc351589913@nixpkgs.nixlore.dev>
In-Reply-To: <74110.patch.da2a9541d451@nixpkgs.nixlore.dev>
References: <74110@nixpkgs.nixlore.dev> <74110.patch.da2a9541d451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74110#discussion_r351589913
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/m3u8/default.nix b/pkgs/development/python-modules/m3u8/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "1kbfrdw1dbrjdqxj23r4b5hwc7b5dmlpprs3ryia4wnbsfygx54w";
> +  };
> +
> +  propagatedBuildInputs = [ requests iso8601 ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/globocom/m3u8";
> +    description = "Python m3u8 parser.";

Description should not end with period
