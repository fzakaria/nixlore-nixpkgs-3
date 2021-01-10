From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gdub: init at 0.2.0
Date: Sun, 10 Jan 2021 19:34:31 +0000
Message-ID: <82989.rc554612288@nixpkgs.nixlore.dev>
In-Reply-To: <82989.patch.49e8ce13eae7@nixpkgs.nixlore.dev>
References: <82989@nixpkgs.nixlore.dev> <82989.patch.49e8ce13eae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82989#discussion_r554612288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11459,6 +11459,7 @@ in
>    gradle_4 = gradle_4_10;
>    gradle_5 = res.gradleGen.gradle_5_6;
>    gradle_6 = res.gradleGen.gradle_6_7;
> +  gdub = callPackage ../development/tools/build-managers/gdub { };

Please sort this.
