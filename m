From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphonenumber: init at 8.9.9
Date: Sun, 29 Jul 2018 19:05:04 +0000
Message-ID: <43397.rc205983986@nixpkgs.nixlore.dev>
In-Reply-To: <43397.patch.eca17c4a7f36@nixpkgs.nixlore.dev>
References: <43397@nixpkgs.nixlore.dev> <43397.patch.eca17c4a7f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43397#discussion_r205983986
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libphonenumber/default.nix b/pkgs/development/libraries/libphonenumber/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    icu
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Google's i18n library for parsing and using phone numbers";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ illegalprime ];
> +  };

Nitpick: Can you move this meta section to the very bottom? It's somewhat of a convention
