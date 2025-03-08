From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scarab: Add version test
Date: Sat, 08 Mar 2025 15:05:28 +0000
Message-ID: <345209.rc1986098573@nixpkgs.nixlore.dev>
In-Reply-To: <345209.r2669206362@nixpkgs.nixlore.dev>
References: <345209@nixpkgs.nixlore.dev> <345209.r2669206362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345209#discussion_r1986098573
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308150528.jKjZLo1IKGMUoOwVbCXzVfrT8-89iyEtiJZD--7gc4Y@z>

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -993,6 +993,7 @@ in {
>    sanoid = handleTest ./sanoid.nix {};
>    saunafs = handleTest ./saunafs.nix {};
>    scaphandre = handleTest ./scaphandre.nix {};

Please use runTest
