From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chemistry-related commits, jmol init, bumped pymol, avogadro and tidied up all-packages.nix
Date: Sun, 03 Dec 2017 09:21:36 +0000
Message-ID: <31876.rc154518510@nixpkgs.nixlore.dev>
In-Reply-To: <31876.patch.7837d836223b@nixpkgs.nixlore.dev>
References: <31876@nixpkgs.nixlore.dev> <31876.patch.7837d836223b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31876#discussion_r154518510
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14250,9 +14244,6 @@ with pkgs;
>  
>    docker-machine = callPackage ../applications/networking/cluster/docker-machine { };
>    docker-machine-kvm = callPackage ../applications/networking/cluster/docker-machine/kvm.nix { };
> -  docker-machine-xhyve = callPackage ../applications/networking/cluster/docker-machine/xhyve.nix {

Why do you remove this? This seems unrelated to the other changes in this PR.
