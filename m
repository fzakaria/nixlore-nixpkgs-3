From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP/feedback request: add SSB tale:net
Date: Fri, 14 Dec 2018 11:32:27 +0000
Message-ID: <46521.rc241725575@nixpkgs.nixlore.dev>
In-Reply-To: <46521.patch.01722f424d5b@nixpkgs.nixlore.dev>
References: <46521@nixpkgs.nixlore.dev> <46521.patch.01722f424d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46521#discussion_r241725575
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb/talenet/default.nix b/pkgs/applications/networking/ssb/talenet/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +# auxilary dep to scuttle-shell - needs to avail at runtime
> +, systrayhelper
> +}:
> +
> +let
> +  # might become a problem with electron once this builds
> +  # just a workaround anyway: https://github.com/svanderburg/node2nix/issues/106#issuecomment-418707444
> +  nodejs = nodejs-6_x;

Could you check if this has been [solved](https://github.com/svanderburg/node2nix/issues/106#issuecomment-442952578)?
