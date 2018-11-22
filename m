From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LizardFS: 3.11.3 -> 3.12.0, add Berkeley DB support
Date: Thu, 22 Nov 2018 10:24:51 +0000
Message-ID: <50904.rc235672083@nixpkgs.nixlore.dev>
In-Reply-To: <50904.r177589764@nixpkgs.nixlore.dev>
References: <50904@nixpkgs.nixlore.dev> <50904.r177589764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50904#discussion_r235672083
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/lizardfs/spdlog.nix b/pkgs/tools/filesystems/lizardfs/spdlog.nix
> @@ -0,0 +1,10 @@
> +{ fetchzip }:

This file so small that it can be integrated it into default.nix. I think this would increase the readability.
