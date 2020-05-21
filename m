From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.volume-mixer: bring it back and fix it
Date: Thu, 21 May 2020 09:02:37 +0000
Message-ID: <87481.rc428533244@nixpkgs.nixlore.dev>
In-Reply-To: <87481.rc426974565@nixpkgs.nixlore.dev>
References: <87481@nixpkgs.nixlore.dev> <87481.rc426974565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87481#discussion_r428533244
X-GitHub-Login: bjornfor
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

Me neither. Do you want to be removed fron the maintainers list?
