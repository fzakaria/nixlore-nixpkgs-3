From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qmplay2: 26.06.27 -> 26.08.02
Date: Sat, 15 Aug 2026 18:24:42 +0000
Message-ID: <548515.rc3789972166@nixpkgs.nixlore.dev>
In-Reply-To: <548515.rc3789705703@nixpkgs.nixlore.dev>
References: <548515@nixpkgs.nixlore.dev> <548515.rc3789705703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548515#discussion_r3789972166
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260815182442.x2xOGB_XOP04hCruzONl1B1-WjPGKi4ZmKrcMdz7S_U@z>

> diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
> @@ -21,13 +21,13 @@
>      let
>        self = {
>          pname = "vulkan-headers";

I just bumped the pinned version to a newer one, and it compiled fine. I can try switching to the global vulkan-headers package if that's preferred.
