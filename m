From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ffmpeg-python: init at 0.2.0
Date: Sun, 01 Dec 2019 21:57:26 +0000
Message-ID: <73194.rc352376003@nixpkgs.nixlore.dev>
In-Reply-To: <73194.rc344565379@nixpkgs.nixlore.dev>
References: <73194@nixpkgs.nixlore.dev> <73194.rc344565379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73194#discussion_r352376003
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpeg-python/default.nix b/pkgs/development/python-modules/ffmpeg-python/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ future ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python bindings for FFmpeg - with complex filtering support";

It builds a command line and then calls the ffmpeg cli utility.
