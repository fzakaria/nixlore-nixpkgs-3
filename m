From: "thpham" <thpham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serviio: init at 1.9
Date: Fri, 19 Jan 2018 18:09:52 +0000
Message-ID: <34053.rc162692930@nixpkgs.nixlore.dev>
In-Reply-To: <34053.rc162688062@nixpkgs.nixlore.dev>
References: <34053@nixpkgs.nixlore.dev> <34053.rc162688062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34053#discussion_r162692930
X-GitHub-Login: thpham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/serviio/default.nix b/pkgs/servers/serviio/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = with stdenv.lib; {
> +    homepage = http://serviio.org;
> +    description = "UPnP Media Streaming Server";
> +    longDescription = ''
> +      Serviio is a free media server. It allows you to stream your media files (music, video or images)
> +      to any DLNA-certified renderer device (e.g. a TV set, Bluray player, games console) on your home network.
> +    '';
> +    license = licenses.free;

You're right, I hesitated. It's kind of "Freemium". Fully functional during 14 days with the Pro version, then free with limited features.
