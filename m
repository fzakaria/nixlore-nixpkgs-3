From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksmoothdock: init at 6.3 stable
Date: Thu, 28 May 2020 10:52:29 +0000
Message-ID: <88204.rc431748535@nixpkgs.nixlore.dev>
In-Reply-To: <88204.r419992659@nixpkgs.nixlore.dev>
References: <88204@nixpkgs.nixlore.dev> <88204.r419992659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88204#discussion_r431748535
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/ksmoothdock/default.nix b/pkgs/desktops/plasma-5/ksmoothdock/default.nix
> @@ -0,0 +1,40 @@
> +{ lib

This package isn't part of Plasma, so it should move to `pkgs/applications/misc/ksmoothdock`.
