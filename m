From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SGX packages
Date: Sat, 26 Oct 2019 21:52:24 +0000
Message-ID: <71529.rc339317289@nixpkgs.nixlore.dev>
In-Reply-To: <71529.patch.72624919e331@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev> <71529.patch.72624919e331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529#discussion_r339317289
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13209,6 +13209,7 @@ in
>    protobuf3_7 = callPackage ../development/libraries/protobuf/3.7.nix { };
>    protobuf3_6 = callPackage ../development/libraries/protobuf/3.6.nix { };
>    protobuf3_1 = callPackage ../development/libraries/protobuf/3.1.nix { };
> +  protobuf3_0 = callPackage ../development/libraries/protobuf/3.0.nix { };
>    protobuf2_5 = callPackage ../development/libraries/protobuf/2.5.nix { };

Is this a protobuf thing that only very specific versions are compatible with things? If not it would be great if you could use 3.1 or later for this instead of adding another version
