From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.2 -> 1.6.3
Date: Thu, 15 Mar 2018 02:16:27 +0000
Message-ID: <36865.rc174661082@nixpkgs.nixlore.dev>
In-Reply-To: <36865.rc173865867@nixpkgs.nixlore.dev>
References: <36865@nixpkgs.nixlore.dev> <36865.rc173865867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36865#discussion_r174661082
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
> @@ -1,36 +1,37 @@
> [...]
> +  meta = with lib; {
>      description = "An open source MQTT v3.1/3.1.1 broker";
> -    platforms = stdenv.lib.platforms.unix;
> +    homepage = https://mosquitto.org/;
>      # http://www.eclipse.org/legal/epl-v10.html (free software, copyleft)
> -    license = stdenv.lib.licenses.epl10;
> +    license = licenses.epl10;
> +    maintainer = with maintainers; [ peterhoeg ];

:+1:
