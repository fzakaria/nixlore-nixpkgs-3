From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] x265: 2.9 -> 3.0
Date: Fri, 24 May 2019 17:26:40 +0000
Message-ID: <61103.rc287451023@nixpkgs.nixlore.dev>
In-Reply-To: <61103.r241860386@nixpkgs.nixlore.dev>
References: <61103@nixpkgs.nixlore.dev> <61103.r241860386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61103#discussion_r287451023
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
> @@ -16,32 +17,18 @@ in
> [...]
> -    # Applies on v2.9 only, this should be removed at next update
> -    (fetchpatch {
> -      url = "https://bitbucket.org/multicoreware/x265/commits/471726d3a0462739ff8e3518eb1a1e8a01de4e8d/raw";
> -      sha256 = "0mj8lb8ng8lrhzjavap06vjhqf6j0r3sn76c6rhs3012f86lv928";
> -    })
> -    # Fix build on ARM (#406) 
> -    (fetchpatch {
> -      url = "https://bitbucket.org/multicoreware/x265/issues/attachments/406/multicoreware/x265/1527562952.26/406/X265-2.8-asm-primitives.patch";

This patch has not been applied on 3.0 (issue still open) so it should be kept.
