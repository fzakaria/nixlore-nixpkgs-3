From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maa-assistant-arknights: 5.24.2 -> 6.23.4
Date: Mon, 19 Oct 2026 03:18:29 +0000
Message-ID: <575756.rc4310043306@nixpkgs.nixlore.dev>
In-Reply-To: <575756.patch.c64463e66914@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev> <575756.patch.c64463e66914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756#discussion_r4310043306
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019031829._ef9SZEB7Kuw0fAEBAZJenDr9XQ6E0EVcNl2w3Gz6JI@z>

> diff --git a/pkgs/by-name/ma/maa-assistant-arknights/missing-unordered-map-include.patch b/pkgs/by-name/ma/maa-assistant-arknights/missing-unordered-map-include.patch
> @@ -0,0 +1,10 @@
> +--- a/src/MaaCore/Config/Roguelike/RoguelikeMapConfig.h
> ++++ b/src/MaaCore/Config/Roguelike/RoguelikeMapConfig.h
> +@@ -1,5 +1,7 @@
> + #pragma once
> +
> ++#include <unordered_map>

upstream?
