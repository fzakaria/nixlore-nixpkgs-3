From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] axoloti: init at 1.0.12
Date: Sat, 26 Aug 2017 13:02:55 +0000
Message-ID: <28328.rc135388596@nixpkgs.nixlore.dev>
In-Reply-To: <28328@nixpkgs.nixlore.dev>
References: <28328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28328#discussion_r135388596
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -60,7 +60,7 @@ in pythonPackages.buildPythonApplication rec {
>      owner = "foosel";
>      repo = "OctoPrint";
>      rev = version;
> -    sha256 = "06l8khbq3waaaa4cqpv6056w1ziylkfgzlb28v30i1h234rlkknq";
> +    sha256 = "1hci8cfmbzcghla1vmrcn6zicm8nj50drm7gp2hkr0drglq5fgr2";

Please make this a separate commit.
