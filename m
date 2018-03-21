From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunner-pass: init at version v1.3.0
Date: Wed, 21 Mar 2018 20:25:54 +0000
Message-ID: <37494.rc176226446@nixpkgs.nixlore.dev>
In-Reply-To: <37494.patch.0c95dee8cb44@nixpkgs.nixlore.dev>
References: <37494@nixpkgs.nixlore.dev> <37494.patch.0c95dee8cb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37494#discussion_r176226446
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/krunner-pass/default.nix b/pkgs/tools/security/krunner-pass/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +in
> +mkDerivation rec {
> +  name = "${pname}-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "akermu";
> +    repo = "krunner-pass";
> +    rev = "a541cf126689fa27665248aa1d7f934fc551a0c7";

You can use the version number as a git tag.
