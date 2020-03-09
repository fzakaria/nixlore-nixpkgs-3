From: "ymeister" <ymeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Mon, 09 Mar 2020 12:28:54 +0000
Message-ID: <82003.rc389628958@nixpkgs.nixlore.dev>
In-Reply-To: <82003.rc389605951@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.rc389605951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r389628958
X-GitHub-Login: ymeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/alsaequal/alsaequal.1 b/pkgs/tools/audio/alsaequal/alsaequal.1
> @@ -0,0 +1,146 @@
> +.TH ALSAEQUAL 1

Yes. I decided not to use "etc/asound.conf" as it could cause collision with other packages, so I basically rewrote "README" that states what each option in configuration is for and added a configuration example suitable for nix.
