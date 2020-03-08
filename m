From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Sun, 08 Mar 2020 09:08:12 +0000
Message-ID: <82003.rc389350050@nixpkgs.nixlore.dev>
In-Reply-To: <82003.patch.a0c9e953c7e0@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.patch.a0c9e953c7e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r389350050
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/alsaequal/default.nix b/pkgs/tools/audio/alsaequal/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    EOF
> +    chmod 755 "$out/bin/alsaequal"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Real-time adjustable equalizer plugin for ALSA";
> +    homepage = https://thedigitalmachine.net/alsaequal.html;
> +    license = licenses.gpl2;

Add yourself as maintainer.
