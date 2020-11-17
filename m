From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.volume-mixer: bring it back and fix it
Date: Tue, 17 Nov 2020 12:34:35 +0000
Message-ID: <87481.rc525120036@nixpkgs.nixlore.dev>
In-Reply-To: <87481.rc426974565@nixpkgs.nixlore.dev>
References: <87481@nixpkgs.nixlore.dev> <87481.rc426974565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87481#discussion_r525120036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/volume-mixer/default.nix b/pkgs/desktops/gnome-3/extensions/volume-mixer/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  uuid = "shell-volume-mixer@derhofbauer.at";
> +
> +  meta = with stdenv.lib; {
> +    description = "GNOME Shell Extension allowing separate configuration of PulseAudio devices";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ aneeshusa ];

I think that can interpreted that as a yes but it would be great to find someone that uses it to find bugs etc.
