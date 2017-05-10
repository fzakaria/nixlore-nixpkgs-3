From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmvs: init at current master
Date: Wed, 10 May 2017 16:59:38 +0000
Message-ID: <25672.rc115795608@nixpkgs.nixlore.dev>
In-Reply-To: <25672.patch.ae415af7840a@nixpkgs.nixlore.dev>
References: <25672@nixpkgs.nixlore.dev> <25672.patch.ae415af7840a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25672#discussion_r115795608
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "a3b3600";
> +  name = "openmvs-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "cdcseacave";
> +    repo = "openmvs";
> +
> +    rev = "a3b360016660a1397f6eb6c070c2c19bbb4c7590";

So you did not choose a release because of dependency incompatibilities?
https://github.com/cdcseacave/openMVS/releases
