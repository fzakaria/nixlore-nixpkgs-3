From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: init at 0.4.0
Date: Sat, 01 Jun 2019 09:32:29 +0000
Message-ID: <62267.rc289599112@nixpkgs.nixlore.dev>
In-Reply-To: <62267.rc289587718@nixpkgs.nixlore.dev>
References: <62267@nixpkgs.nixlore.dev> <62267.rc289587718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62267#discussion_r289599112
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/routinator/default.nix b/pkgs/servers/routinator/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "routinator-${version}";

[nixpkgs/manual](https://nixos.org/nixpkgs/manual/#compiling-rust-applications-with-cargo) should include this as well.
Thanks for your feedback.
