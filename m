From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qmplay2: 26.06.27 -> 26.12.21
Date: Sat, 15 Aug 2026 15:57:09 +0000
Message-ID: <548515.rc3789705703@nixpkgs.nixlore.dev>
In-Reply-To: <548515.patch.9ffe85d8a7b4@nixpkgs.nixlore.dev>
References: <548515@nixpkgs.nixlore.dev> <548515.patch.9ffe85d8a7b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548515#discussion_r3789705703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260815155709.oLCdOHMkDQDpfQ62FLijEjeHJ1hNy0QMlM_r5glxhlE@z>

> diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
> @@ -21,13 +21,13 @@
>      let
>        self = {
>          pname = "vulkan-headers";

Why are we not using the global vulkan headers package?
