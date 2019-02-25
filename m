From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init pythonPackages.firetv for home-assistant
Date: Mon, 25 Feb 2019 08:35:09 +0000
Message-ID: <56324.rc259718959@nixpkgs.nixlore.dev>
In-Reply-To: <56324.rc259646515@nixpkgs.nixlore.dev>
References: <56324@nixpkgs.nixlore.dev> <56324.rc259646515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56324#discussion_r259718959
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pure-python-adb-homeassistant/default.nix b/pkgs/development/python-modules/pure-python-adb-homeassistant/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "fe6d90220a6880649f6d6df4e707ce5034676710ee6146145ef995f7b769a482";
> +  };
> +
> +  meta = with lib; {
> +    description = "Pure python implementation of the adb client";
> +    homepage = https://github.com/Swind/pure-python-adb;

Even though there seems no appropriate branch at https://github.com/JeffLIrion/pure-python-adb, I'd say let's set this as upstream.
