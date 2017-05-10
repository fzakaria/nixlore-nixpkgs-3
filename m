From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmvs: init at current master
Date: Wed, 10 May 2017 17:02:56 +0000
Message-ID: <25672.rc115796346@nixpkgs.nixlore.dev>
In-Reply-To: <25672.rc115795608@nixpkgs.nixlore.dev>
References: <25672@nixpkgs.nixlore.dev> <25672.rc115795608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25672#discussion_r115796346
X-GitHub-Login: mdaiter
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

@Mic92 , not really. It's more so because the release cycle has currently stagnated, and we would be using code from more than a year ago. In this time, significant amounts of commits and bug patches have been released that have significantly impacted the stability and robustness of the software.
