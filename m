From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boulder: init at release-2019-10-13
Date: Fri, 18 Oct 2019 12:02:35 +0000
Message-ID: <71324.rc336455979@nixpkgs.nixlore.dev>
In-Reply-To: <71324.patch.88c80893baba@nixpkgs.nixlore.dev>
References: <71324@nixpkgs.nixlore.dev> <71324.patch.88c80893baba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71324#discussion_r336455979
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10518,6 +10518,8 @@ in
>    botan = callPackage ../development/libraries/botan { openssl = openssl_1_0_2; };
>    botan2 = callPackage ../development/libraries/botan/2.0.nix { };
>  
> +  boulder = callPackage ../tools/admin/boulder { };

(nitpick) it should rather be in the `### TOOLS` section, between bonfire and buildbot
