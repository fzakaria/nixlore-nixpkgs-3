From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Thu, 11 Oct 2018 06:03:39 +0000
Message-ID: <47631.rc224323595@nixpkgs.nixlore.dev>
In-Reply-To: <47631.patch.f20899dd41f8@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev> <47631.patch.f20899dd41f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#discussion_r224323595
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cozy-audiobooks/default.nix b/pkgs/applications/audio/cozy-audiobooks/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    gstreamer
> +    gst-plugins-good
> +    gst-plugins-ugly
> +    gst-plugins-base
> +  ]);
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    python

You can drop this `python`.
