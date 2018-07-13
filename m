From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s4cmd: init at 2.0.1
Date: Fri, 13 Jul 2018 09:37:04 +0000
Message-ID: <43459.rc202297292@nixpkgs.nixlore.dev>
In-Reply-To: <43459.rc202233641@nixpkgs.nixlore.dev>
References: <43459@nixpkgs.nixlore.dev> <43459.rc202233641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43459#discussion_r202297292
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/s4cmd/default.nix b/pkgs/tools/networking/s4cmd/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, python3Packages }:

The key point is not what it runs now, but to show that it is compatible with both. This is/was important for the whole 2 to 3 migration. But, as that's not really happening I don't care much anymore.
