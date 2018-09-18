From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adafruit-ampy: Init at 1.0.5
Date: Tue, 18 Sep 2018 16:47:39 +0000
Message-ID: <46836.rc218509997@nixpkgs.nixlore.dev>
In-Reply-To: <46836.patch.69bbd25ccb35@nixpkgs.nixlore.dev>
References: <46836@nixpkgs.nixlore.dev> <46836.patch.69bbd25ccb35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46836#discussion_r218509997
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/adafruit-ampy/default.nix b/pkgs/development/tools/adafruit-ampy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Utility to interact with a MicroPython board over a serial connection";
> +    homepage = https://github.com/adafruit/ampy;
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = [];
> +    platforms = stdenv.lib.platforms.unix;

is darwin not supported?
