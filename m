From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral: init at 0.2.6
Date: Tue, 13 Aug 2019 17:24:31 +0000
Message-ID: <66420.rc313518333@nixpkgs.nixlore.dev>
In-Reply-To: <66420.rc313266310@nixpkgs.nixlore.dev>
References: <66420@nixpkgs.nixlore.dev> <66420.rc313266310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66420#discussion_r313518333
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/maestral/default.nix b/pkgs/applications/networking/maestral/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, python3Packages, fetchFromGitHub, wrapQtAppsHook

this may be true but also did not solve the problem I'm having
