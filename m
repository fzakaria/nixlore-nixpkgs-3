From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apmplanner-2: 2.0.26 -> 2.0.27-rc1
Date: Sat, 11 May 2019 07:48:18 +0000
Message-ID: <60473.rc283086502@nixpkgs.nixlore.dev>
In-Reply-To: <60473.patch.a670a8dbb1bc@nixpkgs.nixlore.dev>
References: <60473@nixpkgs.nixlore.dev> <60473.patch.a670a8dbb1bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60473#discussion_r283086502
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/apmplanner2/default.nix b/pkgs/applications/science/robotics/apmplanner2/default.nix
> @@ -6,12 +6,12 @@
>  stdenv.mkDerivation rec {
>    name = "apmplanner2-${version}";
>    # TODO revert Qt59 to Qt5 in pkgs/top-level/all-packages.nix on next release

That comment can be ~removed then~ updated to Qt511
