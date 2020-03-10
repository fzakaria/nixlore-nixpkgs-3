From: "ymeister" <ymeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Tue, 10 Mar 2020 12:08:28 +0000
Message-ID: <82003.rc390268642@nixpkgs.nixlore.dev>
In-Reply-To: <82003.rc389605951@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.rc389605951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r390268642
X-GitHub-Login: ymeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/alsaequal/alsaequal.1 b/pkgs/tools/audio/alsaequal/alsaequal.1
> @@ -0,0 +1,146 @@
> +.TH ALSAEQUAL 1

Well, it's a shame then. To use this plugin on nix you have to point the configuration to the right library, but the way to do so is not particularly widespread, and I haven't been able to find it in the ALSA documentation, so the end-user will be left on his own. But I do understand your concerns, so I will just push the upstream version (likely tomorrow, I have some technical difficulties currently), and maybe if I find some time later, I will add this info to nixos packages notes.
