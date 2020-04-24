From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Fri, 24 Apr 2020 12:04:11 +0000
Message-ID: <85899.rc414522752@nixpkgs.nixlore.dev>
In-Reply-To: <85899.patch.b3499b7b40dc@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.patch.b3499b7b40dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r414522752
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynput/default.nix b/pkgs/development/python-modules/pynput/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  propagatedBuildInputs = [ sphinx setuptools-lint xlib ];
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A library to control and monitor input devices";
> +    homepage = "https://github.com/moses-palmer/pynput";

`platforms` is missing.
