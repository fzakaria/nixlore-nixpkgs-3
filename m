From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-forecastio: init at 1.4.0
Date: Fri, 15 Jun 2018 15:48:13 +0000
Message-ID: <42052.rc195782924@nixpkgs.nixlore.dev>
In-Reply-To: <42052.rc195627125@nixpkgs.nixlore.dev>
References: <42052@nixpkgs.nixlore.dev> <42052.rc195627125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42052#discussion_r195782924
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -766,7 +766,7 @@
>      "sensor.cups" = ps: with ps; [ pycups ];
>      "sensor.currencylayer" = ps: with ps; [  ];
>      "sensor.daikin" = ps: with ps; [  ];
> -    "sensor.darksky" = ps: with ps; [  ];
> +    "sensor.darksky" = ps: with ps; [ python-forecastio ];

exactly, but how can i get the `parse-requirements.py` to find this requirement and add it automatically to the list of components?
