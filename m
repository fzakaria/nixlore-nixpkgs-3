From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests: update base16 hash to more conventional base32 hash
Date: Mon, 25 Feb 2019 09:59:35 +0000
Message-ID: <55468.rc259750243@nixpkgs.nixlore.dev>
In-Reply-To: <55468.patch.f59971847a54@nixpkgs.nixlore.dev>
References: <55468@nixpkgs.nixlore.dev> <55468.patch.f59971847a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55468#discussion_r259750243
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-kerberos/default.nix b/pkgs/development/python-modules/requests-kerberos/default.nix
> @@ -20,7 +20,7 @@ buildPythonPackage rec {
>  
>    meta = with stdenv.lib; {
>      description = "An authentication handler for using Kerberos with Python Requests.";
> -    homepage    = "https://github.com/requests/requests-kerberos";
> +    homepage    = https://github.com/requests/requests-kerberos;

url are their own type and they're unquoted
