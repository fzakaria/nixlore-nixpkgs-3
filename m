From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LizardFS: 3.11.3 -> 3.12.0, add Berkeley DB support
Date: Thu, 22 Nov 2018 13:50:58 +0000
Message-ID: <50904.rc235732550@nixpkgs.nixlore.dev>
In-Reply-To: <50904.rc235672083@nixpkgs.nixlore.dev>
References: <50904@nixpkgs.nixlore.dev> <50904.rc235672083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50904#discussion_r235732550
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/lizardfs/spdlog.nix b/pkgs/tools/filesystems/lizardfs/spdlog.nix
> @@ -0,0 +1,10 @@
> +{ fetchzip }:

Agreed. I've updated the commit to do that.
