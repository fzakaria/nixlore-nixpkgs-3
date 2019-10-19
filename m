From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Sat, 19 Oct 2019 15:37:29 +0000
Message-ID: <71389.rc336742004@nixpkgs.nixlore.dev>
In-Reply-To: <71389.r304218598@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev> <71389.r304218598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#discussion_r336742004
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stups-fullstop/default.nix b/pkgs/development/python-modules/stups-fullstop/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "1.1.31";
> +  doCheck = false;
> +  propagatedBuildInputs = [
> +    requests
> +    stups-cli-support
> +    stups-zign
> +  ];
> +  src = super.fetchPypi {

```suggestion
  src = fetchPypi {
```
