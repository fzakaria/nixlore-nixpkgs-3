From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Wed, 28 Jun 2017 23:49:26 +0000
Message-ID: <25600.rc124684107@nixpkgs.nixlore.dev>
In-Reply-To: <25600.rc124670637@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.rc124670637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r124684107
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  pkgname = "nylas-mail";
> +  version = "2.0.32";
> +  subVersion = "fec7941";
> +
> +  src =
> +    if stdenv.system == "x86_64-linux" then
> +      fetchurl {
> +        url = "https://edgehill.s3-us-west-2.amazonaws.com/${version}-${subVersion}/linux-deb/x64/NylasMail.deb";

Of course. I too would prefer to have it built by Nixpkgs. If I get the chance to look at it again, maybe I'll see if I can get it to build.
