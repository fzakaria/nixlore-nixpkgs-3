From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 2.2.0 -> 2.2.1
Date: Fri, 24 Mar 2017 21:04:17 +0000
Message-ID: <24301.rc107999217@nixpkgs.nixlore.dev>
In-Reply-To: <24301.patch.8c2f986ed1a2@nixpkgs.nixlore.dev>
References: <24301@nixpkgs.nixlore.dev> <24301.patch.8c2f986ed1a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24301#discussion_r107999217
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -6,11 +6,11 @@

put: with stdenv.lib; at top and remove stdenv.lib through out the nix file
