From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Sat, 12 May 2018 08:23:58 +0000
Message-ID: <40395.rc187767903@nixpkgs.nixlore.dev>
In-Reply-To: <40395.patch.1aed57c2225d@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev> <40395.patch.1aed57c2225d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#discussion_r187767903
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
> @@ -0,0 +1,59 @@
> +{ pkgs
> +, stdenv
> +, lib

`lib` is available as `stdenv.lib`
