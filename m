From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.volume-mixer: bring it back and fix it
Date: Tue, 01 Dec 2020 08:29:02 +0000
Message-ID: <87481.rc533152132@nixpkgs.nixlore.dev>
In-Reply-To: <87481.patch.7a090b839984@nixpkgs.nixlore.dev>
References: <87481@nixpkgs.nixlore.dev> <87481.patch.7a090b839984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87481#discussion_r533152132
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/volume-mixer/default.nix b/pkgs/desktops/gnome-3/extensions/volume-mixer/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  uuid = "shell-volume-mixer@derhofbauer.at";
> +
> +  meta = with stdenv.lib; {
> +    description = "GNOME Shell Extension allowing separate configuration of PulseAudio devices";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ bjornfor ];
> +    homepage = https://github.com/aleho/gnome-shell-volume-mixer;

Unquoted URLs are deprecated: https://github.com/NixOS/rfcs/pull/45
