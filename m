From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Wed, 10 May 2017 21:14:29 +0000
Message-ID: <25600.rc115854497@nixpkgs.nixlore.dev>
In-Reply-To: <25600.rc115793064@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.rc115793064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r115854497
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +             --set-rpath ${gcc-unwrapped.lib}/lib \
> +        $out/share/nylas-mail/resources/apm/bin/node
> +   '';
> +
> +   meta = {
> +     description = "Nylas Mail is an open-source mail client built on the modern web with Electron, React, and Flux. It is designed to be extensible, so it's easy to create new experiences and workflows around email.";
> +     license = stdenv.lib.licenses.gpl3;
> +     homepage = https://nylas.com;

Sure. I don't have any experience maintaining a package so i'm not sure what it entails, but I'll give it a shot.
