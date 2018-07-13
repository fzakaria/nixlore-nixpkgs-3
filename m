From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s4cmd: init at 2.0.1
Date: Fri, 13 Jul 2018 03:13:54 +0000
Message-ID: <43459.rc202233641@nixpkgs.nixlore.dev>
In-Reply-To: <43459.patch.47dfba89d18d@nixpkgs.nixlore.dev>
References: <43459@nixpkgs.nixlore.dev> <43459.patch.47dfba89d18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43459#discussion_r202233641
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/s4cmd/default.nix b/pkgs/tools/networking/s4cmd/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, python3Packages }:

@FRidh this application works and has support for both python2 and python3; should I set this as `pythonPackages` and let it float to that alias, or should I advertise that it works with python3 as above?
