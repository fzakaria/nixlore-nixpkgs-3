From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mesa: init at 0.8.6
Date: Fri, 18 Oct 2019 04:37:10 +0000
Message-ID: <71244.rc336317572@nixpkgs.nixlore.dev>
In-Reply-To: <71244.rc336249374@nixpkgs.nixlore.dev>
References: <71244@nixpkgs.nixlore.dev> <71244.rc336249374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71244#discussion_r336317572
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mesa/default.nix b/pkgs/development/python-modules/mesa/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "mesa";
> +  version = "0.8.6";
> +
> +  # According to their docs, this library is for Python 3+.
> +  disabled = isPy27;
> +
> +  src = fetchFromGitHub {
> +    repo = "mesa";

Oh, sure. Don't know how that happened :laughing:
