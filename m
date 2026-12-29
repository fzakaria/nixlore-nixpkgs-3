From: "kdeldycke" <kdeldycke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.extra-platforms: 14.0.1 -> 15.1.0
Date: Tue, 29 Dec 2026 17:36:00 +0000
Message-ID: <605972.rc5089006202@nixpkgs.nixlore.dev>
In-Reply-To: <605972.patch.728d1ee45877@nixpkgs.nixlore.dev>
References: <605972@nixpkgs.nixlore.dev> <605972.patch.728d1ee45877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605972#discussion_r5089006202
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/extra-platforms/default.nix b/pkgs/development/python-modules/extra-platforms/default.nix

The whole `disabledTestPaths` can be deleted as this exception is now fixed in the 15.1.0 release of extra-platforms.

Could the committer who merges this remove those four lines? I cannot push to the branch.
