From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fly: 6.0.0 -> 6.1.0
Date: Fri, 15 May 2020 12:27:53 +0000
Message-ID: <87885.rc425766820@nixpkgs.nixlore.dev>
In-Reply-To: <87885.patch.44c053349758@nixpkgs.nixlore.dev>
References: <87885@nixpkgs.nixlore.dev> <87885.patch.44c053349758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87885#discussion_r425766820
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/fly/default.nix b/pkgs/development/tools/continuous-integration/fly/default.nix
> @@ -1,17 +1,17 @@
> [...]
>      repo = "concourse";
>      rev = "v${version}";
> -    sha256 = "0chavwymyh5kv4fkvdjvf3p5jjx4yn9aavq66333xnsl5pn7q9dq";
> +    sha256 = "14sm3xwhm6pfln18i9f9dyj7s2wcri43rxj4s1cja7nwqr5sqb3x";
>    };
>  
> -  vendorSha256 = "127mc1wzqhn0l4ni6qxcx06qfdb1cgahzypjrs4vgr6i4sipjxck";
> +  vendorSha256 = "0000000000000000000000000000000000000000000000000000";

This doesn't work. If I use `1c099sn5rrvj805va1lyjlbv7i2g1z5bxyaisv5l9365z0lv1cwm`, the package compiles fine though.
