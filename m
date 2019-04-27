From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scriptcommunicator: init at 05.10
Date: Sat, 27 Apr 2019 00:18:04 +0000
Message-ID: <36747.rc279134865@nixpkgs.nixlore.dev>
In-Reply-To: <36747.patch.477eac98482f@nixpkgs.nixlore.dev>
References: <36747@nixpkgs.nixlore.dev> <36747.patch.477eac98482f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36747#discussion_r279134865
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/scriptcommunicator/default.nix b/pkgs/tools/misc/scriptcommunicator/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  buildInputs = [ qtbase qtserialport qtscript makeWrapper ];
> +
> +  # we want QtDesigner available to create UI
> +  propagatedBuildInputs = [ qttools ];
> +
> +  src = fetchurl {
> +      url = "mirror://sourceforge/projects/scriptcommunicator/files/Source/ScriptCommunicator_05_08_source.zip";
> +      sha256 = "f5ae8b1d1031c0d944fdbdd25d23288970e2e1818d214e8eec1b1f49c20f0f4d";

Hash doesn't work anymore. Please update in conjunction with the version update.
