From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_alot:_0.9_=E2=86=92_0.9.1?=
Date: Fri, 15 May 2020 11:58:57 +0000
Message-ID: <87803.rc425752698@nixpkgs.nixlore.dev>
In-Reply-To: <87803.rc425561292@nixpkgs.nixlore.dev>
References: <87803@nixpkgs.nixlore.dev> <87803.rc425561292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87803#discussion_r425752698
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/alot/default.nix b/pkgs/development/python-modules/alot/default.nix
> @@ -16,18 +16,9 @@ buildPythonPackage rec {
>      owner = "pazz";
>      repo = "alot";
>      rev = version;
> -    sha256 = "sha256-WUwOJcq8JE7YO8sFeZwYikCRhpufO0pL6MKu54ZYsHI=";
> +    hash = "sha256:0s94m17yph1gq9f2svipb3bbwbw1s4j3zf2xkg5h91006v8286r6";

Oh, really? Curiously [someone on IRC](https://logs.nix.samueldr.com/nixos/2020-05-14#3458998;) implied that would not be the best way to go, but no worries I'll change it.
