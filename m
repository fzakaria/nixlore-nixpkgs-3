From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: init at 4.4.0.r1
Date: Tue, 19 Mar 2019 10:34:03 +0000
Message-ID: <57859.rc266820687@nixpkgs.nixlore.dev>
In-Reply-To: <57859.patch.a9a03c707388@nixpkgs.nixlore.dev>
References: <57859@nixpkgs.nixlore.dev> <57859.patch.a9a03c707388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57859#discussion_r266820687
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -0,0 +1,69 @@
> +{ stdenv, fetchFromGitHub, python27Packages, substituteAll,

Maybe also add a comment that Python 3 is not supported with a link to https://github.com/Ulauncher/Ulauncher/pull/279. It is the first thing I usually look up when I am editing a package mentioning Python 2.
