From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.alarmdecoder: init at v1.13.9
Date: Sat, 28 Mar 2020 11:32:39 +0000
Message-ID: <83583.rc399651904@nixpkgs.nixlore.dev>
In-Reply-To: <83583.patch.ad65f6009913@nixpkgs.nixlore.dev>
References: <83583@nixpkgs.nixlore.dev> <83583.patch.ad65f6009913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83583#discussion_r399651904
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/alarmdecoder/default.nix b/pkgs/development/python-modules/alarmdecoder/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "alarmdecoder";
> +    rev = version;
> +    sha256 = "0plr2h1qn4ryawbaxf29cfna4wailghhaqy1jcm9kxq6q7b9xqqy";
> +  };
> +
> +  buildInputs = [ pyserial pyftdi pyusb pyopenssl ];
> +
> +  doCheck = true;

https://github.com/nutechsoftware/alarmdecoder/issues/45
