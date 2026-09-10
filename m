From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qmplay2: 26.06.27 -> 26.12.21
Date: Thu, 10 Sep 2026 23:16:56 +0000
Message-ID: <548515.rc3984329694@nixpkgs.nixlore.dev>
In-Reply-To: <548515.rc3789705703@nixpkgs.nixlore.dev>
References: <548515@nixpkgs.nixlore.dev> <548515.rc3789705703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548515#discussion_r3984329694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260910231656.4KcOwXoLQJeVd0JzL29C44CWtsAsi0oeFgpl6CxAOAU@z>

> diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
> @@ -21,13 +21,13 @@
>      let
>        self = {
>          pname = "vulkan-headers";

I would highly prefer using our package for the vulkan headers.
