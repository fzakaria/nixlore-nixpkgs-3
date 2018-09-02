From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sc-controller: 0.4.3 -> 0.4.4
Date: Sun, 02 Sep 2018 18:06:51 +0000
Message-ID: <45939.rc214548580@nixpkgs.nixlore.dev>
In-Reply-To: <45939.rc214534644@nixpkgs.nixlore.dev>
References: <45939@nixpkgs.nixlore.dev> <45939.rc214534644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45939#discussion_r214548580
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/sc-controller/default.nix b/pkgs/misc/drivers/sc-controller/default.nix
> @@ -24,12 +24,15 @@ buildPythonApplication rec {
>  
>    checkInputs = [ pytest ];
>  
> +  patches = [ ./fix-udev.patch ];

Done.
