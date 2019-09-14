From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zake: Skip failing test
Date: Sat, 14 Sep 2019 16:56:07 +0000
Message-ID: <68794.rc324430447@nixpkgs.nixlore.dev>
In-Reply-To: <68794.rc324430152@nixpkgs.nixlore.dev>
References: <68794@nixpkgs.nixlore.dev> <68794.rc324430152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68794#discussion_r324430447
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zake/default.nix b/pkgs/development/python-modules/zake/default.nix
> @@ -19,6 +19,10 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [ kazoo six ];
>    buildInputs = [ testtools ];
>    checkPhase = ''
> +    # Skip test - fails with our new kazoo versoin

Thanks
