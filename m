From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Mon, 09 Mar 2020 14:08:12 +0000
Message-ID: <82003.rc389708863@nixpkgs.nixlore.dev>
In-Reply-To: <82003.rc389605951@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.rc389605951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r389708863
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/alsaequal/alsaequal.1 b/pkgs/tools/audio/alsaequal/alsaequal.1
> @@ -0,0 +1,146 @@
> +.TH ALSAEQUAL 1

This is not considered a good place for such usage documentation, especially when it's meant specifically for NixOS. I'd add documentation to what shows up eventually in https://nixos.org/nixpkgs/manual/#chap-packages , i.e: https://github.com/NixOS/nixpkgs/tree/master/doc/builders/packages/ .
