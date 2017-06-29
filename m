From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Thu, 29 Jun 2017 06:11:59 +0000
Message-ID: <25600.rc124718845@nixpkgs.nixlore.dev>
In-Reply-To: <25600.rc124378927@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.rc124378927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r124718845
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

@joachifm If you were talking about the `lib.makeLibraryPath` section I could do [this](https://github.com/johnramsden/NixOS/commit/159f14aaf36043714315110f0780ee690669a621), I just passed in the `propagatedBuildInputs` because they were the right packages.
