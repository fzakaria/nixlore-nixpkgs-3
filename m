From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-dl: init at (unstable-)2019-09-22
Date: Fri, 27 Mar 2020 20:45:51 +0000
Message-ID: <83521.rc399529030@nixpkgs.nixlore.dev>
In-Reply-To: <83521.rc399510716@nixpkgs.nixlore.dev>
References: <83521@nixpkgs.nixlore.dev> <83521.rc399510716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83521#discussion_r399529030
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/matrix-dl/default.nix b/pkgs/applications/networking/instant-messengers/matrix-dl/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    matrix-client
> +  ];
> +
> +  meta = with lib; {
> +    description = "Download backlogs from Matrix as raw text";
> +    homepage = src.meta.homepage;
> +    license = "unknown";

Ah, right.
