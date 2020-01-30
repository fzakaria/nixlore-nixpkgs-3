From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appdaemon: 3.0.5 -> 4.0.1
Date: Thu, 30 Jan 2020 13:23:19 +0000
Message-ID: <78734.rc372943599@nixpkgs.nixlore.dev>
In-Reply-To: <78734.patch.b23b1e3d7ccc@nixpkgs.nixlore.dev>
References: <78734@nixpkgs.nixlore.dev> <78734.patch.b23b1e3d7ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78734#discussion_r372943599
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  propagatedBuildInputs = [
> +    jsonpickle
> +    ordered-set
> +  ];
> +
> +  meta = with lib; {
> +    description = "Deep Difference and Search of any Python object/data";
> +    homepage = https://github.com/seperman/deepdiff;

Quote the url please.
