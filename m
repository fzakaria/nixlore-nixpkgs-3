From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipster: 2017-02-17 -> 2017-02-27
Date: Wed, 22 Mar 2017 21:40:53 +0000
Message-ID: <24218.rc107540381@nixpkgs.nixlore.dev>
In-Reply-To: <24218.patch.03aff3d22f7c@nixpkgs.nixlore.dev>
References: <24218@nixpkgs.nixlore.dev> <24218.patch.03aff3d22f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24218#discussion_r107540381
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/clipster/default.nix b/pkgs/tools/misc/clipster/default.nix
> @@ -2,13 +2,13 @@

makeWrapper belongs in nativeBuildInputs
