From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix firefox sync-server
Date: Sat, 22 Dec 2018 10:00:03 +0000
Message-ID: <52654.rc243732374@nixpkgs.nixlore.dev>
In-Reply-To: <52654.patch.289188bf5591@nixpkgs.nixlore.dev>
References: <52654@nixpkgs.nixlore.dev> <52654.patch.289188bf5591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52654#discussion_r243732374
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syncserver/default.nix b/pkgs/development/python-modules/syncserver/default.nix
> @@ -16,13 +16,13 @@
> [...]
>    src = fetchgit {
>      url = https://github.com/mozilla-services/syncserver.git;
>      rev = "refs/tags/${version}";
> -    sha256 = "1fsiwihgq3z5b5kmssxxil5g2abfvsf6wfikzyvi4sy8hnym77mb";
> +    sha256 = "0hxjns9hz7a8r87iqr1yfvny4vwj1rlhwcf8bh7j6lsf92mkmgy8";
>    };
>  
>    buildInputs = [ unittest2 ];

`checkInputs`?
