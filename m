From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-libnotify-plus: init at 2018-05-30, as well as dependency
Date: Mon, 18 Jan 2021 18:12:26 +0000
Message-ID: <65426.rc559733356@nixpkgs.nixlore.dev>
In-Reply-To: <65426.patch.322fd187722d@nixpkgs.nixlore.dev>
References: <65426@nixpkgs.nixlore.dev> <65426.patch.322fd187722d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65426#discussion_r559733356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-libnotify-plus/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-libnotify-plus/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildInputs = [ pidgin glib libnotify purple-events ];
> +
> +  configureFlags = [ "--with-purple-plugindir=${placeholder "out"}/lib/purple-2" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://purple-libnotify-plus.sardemff7.net/;
> +    description = "Plugin to provide libnotify interface to Pidgin and Finch";
> +    license = licenses.gpl3;

Plus or Only?
