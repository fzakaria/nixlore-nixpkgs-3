From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] truvari: init at 1.3.2
Date: Fri, 11 Oct 2019 20:14:26 +0000
Message-ID: <70877.rc334157983@nixpkgs.nixlore.dev>
In-Reply-To: <70877.rc333813503@nixpkgs.nixlore.dev>
References: <70877@nixpkgs.nixlore.dev> <70877.rc333813503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70877#discussion_r334157983
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvcf/default.nix b/pkgs/development/python-modules/pyvcf/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildPythonPackage rec {
> +
> +  pname = "PyVCF";
> +  version = "0.6.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    extension = "tar.gz";

Thanks, I didn't know that. Removed it.
