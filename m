From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] video2midi: init at 0.3.7
Date: Thu, 06 Jun 2019 20:09:49 +0000
Message-ID: <61826.rc291351127@nixpkgs.nixlore.dev>
In-Reply-To: <61826.patch.1dc8c1375798@nixpkgs.nixlore.dev>
References: <61826@nixpkgs.nixlore.dev> <61826.patch.1dc8c1375798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61826#discussion_r291351127
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/video2midi/default.nix b/pkgs/tools/audio/video2midi/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm755 v2m.py $out/bin/v2m.py
> +    wrapPythonPrograms
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Youtube synhesia video to midi convesion tool";

synthesia, conversion
