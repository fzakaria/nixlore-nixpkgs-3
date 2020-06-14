From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal: 1.6.0 -> 1.7.2
Date: Sun, 14 Jun 2020 07:11:59 +0000
Message-ID: <88598.rc439799435@nixpkgs.nixlore.dev>
In-Reply-To: <88598.patch.4a0b13b8a017@nixpkgs.nixlore.dev>
References: <88598@nixpkgs.nixlore.dev> <88598.patch.4a0b13b8a017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88598#discussion_r439799435
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -61,10 +61,6 @@ stdenv.mkDerivation rec {
>      json-glib
>    ];
>  
> -  # Seems to get stuck after "PASS: test-portals 39 /portal/inhibit/monitor"
> -  # TODO: investigate!
> -  doCheck = false;

Did you test if the tests are still broken? There were some improvements in 1.7.0.
