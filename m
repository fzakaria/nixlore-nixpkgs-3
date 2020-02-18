From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pantheon: add docs
Date: Tue, 18 Feb 2020 17:20:30 +0000
Message-ID: <80451.rc380818866@nixpkgs.nixlore.dev>
In-Reply-To: <80451.rc380801353@nixpkgs.nixlore.dev>
References: <80451@nixpkgs.nixlore.dev> <80451.rc380801353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80451#discussion_r380818866
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.xml b/nixos/modules/services/x11/desktop-managers/pantheon.xml
> @@ -0,0 +1,158 @@
> +<chapter xmlns="http://docbook.org/ns/docbook"
> +         xmlns:xlink="http://www.w3.org/1999/xlink"
> +         xml:id="sec-pantheon">

It is just a convention, DocBook does not care. See `gnome.nix` for an example how I handled the `id`s in the nested sections.
