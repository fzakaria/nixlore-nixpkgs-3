From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awsebcli: init at 3.10.5
Date: Fri, 01 Sep 2017 11:57:52 +0000
Message-ID: <28428.rc136557922@nixpkgs.nixlore.dev>
In-Reply-To: <28428.rc136502422@nixpkgs.nixlore.dev>
References: <28428@nixpkgs.nixlore.dev> <28428.rc136502422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28428#discussion_r136557922
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  version = "3.10.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1g53z2flhp3navdf8lw6rgh99akf3k0ng1zkkqswvh66zswkxnwn";
> +  };
> +
> +  buildInputs = with localPythonPackageSet.pkgs; [

Thanks, i wasn't aware that was a thing
