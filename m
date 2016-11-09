From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add protobuf 3.1.0
Date: Wed, 09 Nov 2016 21:21:06 +0000
Message-ID: <20291.rc87279398@nixpkgs.nixlore.dev>
In-Reply-To: <20291.patch.96042412d16f@nixpkgs.nixlore.dev>
References: <20291@nixpkgs.nixlore.dev> <20291.patch.96042412d16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20291#discussion_r87279398
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8817,6 +8817,7 @@ in
>    protobuf3_0 = lowPrio (callPackage ../development/libraries/protobuf/3.0.nix { });
>    # 3.0.0-beta-2 is only introduced for tensorflow. remove this version when tensorflow is moved to 3.0.
>    protobuf3_0_0b2 = lowPrio (callPackage ../development/libraries/protobuf/3.0.0-beta-2.nix { });
> +  protobuf3_1 = lowPrio (callPackage ../development/libraries/protobuf/3.1.nix { });

Why is this marked as low prio?
