From: "thelegy" <thelegy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymumble: init at 0.3.1
Date: Tue, 24 Mar 2020 08:48:34 +0000
Message-ID: <83237.rc396985963@nixpkgs.nixlore.dev>
In-Reply-To: <83237.rc396849684@nixpkgs.nixlore.dev>
References: <83237@nixpkgs.nixlore.dev> <83237.rc396849684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83237#discussion_r396985963
X-GitHub-Login: thelegy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymumble/default.nix b/pkgs/development/python-modules/pymumble/default.nix
> @@ -0,0 +1,33 @@
> +{ buildPythonPackage,
> +  fetchFromGitHub,
> +  isPy27,
> +  opuslib,
> +  protobuf,
> +  stdenv,

thanks for the advice, never realized its the same `lib`
