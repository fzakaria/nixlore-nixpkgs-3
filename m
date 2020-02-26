From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add bazel 1 for backwards compatibility
Date: Wed, 26 Feb 2020 10:56:42 +0000
Message-ID: <81033.rc384418980@nixpkgs.nixlore.dev>
In-Reply-To: <81033.rc384404133@nixpkgs.nixlore.dev>
References: <81033@nixpkgs.nixlore.dev> <81033.rc384404133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81033#discussion_r384418980
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/common.nix b/pkgs/development/tools/build-managers/bazel/common.nix
> @@ -0,0 +1,563 @@
> +{ version
> +, sha256
> +, src_deps
> +, javac11

Yeah, I think for consistency that would be good. Usually in these cases we also group the attributes with a small header saying what they are. Look at pkgs/applications/networking/browsers/firefox/common.nix for an example.
