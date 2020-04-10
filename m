From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.sane: init at 2.8.2
Date: Fri, 10 Apr 2020 20:16:24 +0000
Message-ID: <84935.rc406924208@nixpkgs.nixlore.dev>
In-Reply-To: <84935.rc406921708@nixpkgs.nixlore.dev>
References: <84935@nixpkgs.nixlore.dev> <84935.rc406921708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84935#discussion_r406924208
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sane/default.nix b/pkgs/development/python-modules/sane/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [
> +    saneBackends
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/python-pillow/Sane";
> +    description = "Python interface to the SANE scanner and frame grabber ";
> +    license = "https://github.com/python-pillow/Sane/blob/master/COPYING";

Great, didn't know what to put there.
