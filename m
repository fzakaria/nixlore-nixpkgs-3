From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudmonkey: init at 5.3.3 with related dependency argcomplete: init at 1.8.2
Date: Fri, 26 May 2017 20:41:16 +0000
Message-ID: <26124.rc118786156@nixpkgs.nixlore.dev>
In-Reply-To: <26124.patch.4126cc18be48@nixpkgs.nixlore.dev>
References: <26124@nixpkgs.nixlore.dev> <26124.patch.4126cc18be48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26124#discussion_r118786156
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloudmonkey/default.nix b/pkgs/tools/virtualization/cloudmonkey/default.nix
> @@ -0,0 +1,25 @@
> +{ python2Packages, lib }:

FYI, it seems no tests are executed.
