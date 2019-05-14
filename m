From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adafruit-ampy: init at 1.0.7
Date: Tue, 14 May 2019 19:09:08 +0000
Message-ID: <61495.rc283956181@nixpkgs.nixlore.dev>
In-Reply-To: <61495.patch.e5b4f6f4ed46@nixpkgs.nixlore.dev>
References: <61495@nixpkgs.nixlore.dev> <61495.patch.e5b4f6f4ed46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61495#discussion_r283956181
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/adafruit-ampy/default.nix b/pkgs/tools/misc/adafruit-ampy/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonApplication, fetchPypi

Use `python3` as argument instead of the individual Python packages/functions
