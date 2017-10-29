From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] WIP: Python packages cleanup
Date: Sun, 29 Oct 2017 22:00:38 +0000
Message-ID: <30919.rc147596358@nixpkgs.nixlore.dev>
In-Reply-To: <30919.patch.286ca78bf77d@nixpkgs.nixlore.dev>
References: <30919@nixpkgs.nixlore.dev> <30919.patch.286ca78bf77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30919#discussion_r147596358
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fuse/default.nix b/pkgs/development/python-modules/python-fuse/default.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, pkgs
> +, pythonPackages

I think it's better to have explicit dependencies, so please replace "pkgs" and "pythonPackages" with specific packages. (Unless there is a new style going on in nixpkgs python packaging that I've missed.)
