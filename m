From: "ymeister" <ymeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Mon, 09 Mar 2020 14:55:49 +0000
Message-ID: <82003.rc389744019@nixpkgs.nixlore.dev>
In-Reply-To: <82003.rc389605951@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.rc389605951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r389744019
X-GitHub-Login: ymeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/alsaequal/alsaequal.1 b/pkgs/tools/audio/alsaequal/alsaequal.1
> @@ -0,0 +1,146 @@
> +.TH ALSAEQUAL 1

That is not a usage documentation, it describes internal plugin options that can be changed in configuration. The only "usage" part is an example of a configuration, that is suitable for nix.
