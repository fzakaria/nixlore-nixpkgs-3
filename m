From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Tue, 27 Jun 2017 22:10:22 +0000
Message-ID: <25600.rc124409551@nixpkgs.nixlore.dev>
In-Reply-To: <25600.rc124378927@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.rc124378927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r124409551
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +    nodejs
> +    nspr
> +    nss
> +    pango
> +    python2
> +    udev
> +    wget
> +    xorg.libX11

@joachifm What do you mean by passing them in explicitly? Are you talking about where I list them as library paths in `${lib.makeLibraryPath propagatedBuildInputs }`?
