From: "kdeldycke" <kdeldycke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.extra-platforms: 14.0.1 -> 15.1.0
Date: Wed, 30 Dec 2026 12:04:59 +0000
Message-ID: <605972.rc5097788208@nixpkgs.nixlore.dev>
In-Reply-To: <605972.rc5089006202@nixpkgs.nixlore.dev>
References: <605972@nixpkgs.nixlore.dev> <605972.rc5089006202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605972#discussion_r5097788208
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/extra-platforms/default.nix b/pkgs/development/python-modules/extra-platforms/default.nix

Thanks @keenanweaver for the reply! It seems I cannot move this package to `pkgs/by-name` as the latter excludes Python modules if I believe:

https://github.com/NixOS/nixpkgs/blob/32dbab6fb46eae24c367ac76c17dde1bd4a2e6cf/pkgs/by-name/README.md?plain=1#L118-L119 

So I do not have the merge access to this PR:

![Screenshot 2026-12-30 at 13 03 39](https://github.com/user-attachments/assets/1bebcf1e-1e06-406f-86db-cb3719dec4af)

Can you merge both this PR and the other at: https://github.com/NixOS/nixpkgs/pull/605976 ? :)
