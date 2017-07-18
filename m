From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 18 Jul 2017 22:10:43 +0000
Message-ID: <24986.rc128109394@nixpkgs.nixlore.dev>
In-Reply-To: <24986.rc127648655@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.rc127648655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r128109394
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +  src = fetchurl {
> +    url = "https://launchpad.net/onboard/${majorVersion}/${version}/+download/${name}.tar.gz";
> +    sha256 = "01cae1ac5b1ef1ab985bd2d2d79ded6fc99ee04b1535cc1bb191e43a231a3865";
> +  };
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [

@FRidh I'm having trouble figuring out what I need to do here, everything I have tried causes the package to not work. If I use propagatedBuildInputs the program runs fine. Do you have an example of what I should be doing, I can't get this working.
