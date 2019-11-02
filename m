From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3packages.stytra: init at 0.8.26
Date: Sat, 02 Nov 2019 02:11:16 +0000
Message-ID: <72353.rc341795282@nixpkgs.nixlore.dev>
In-Reply-To: <72353.patch.59010c6f29be@nixpkgs.nixlore.dev>
References: <72353@nixpkgs.nixlore.dev> <72353.patch.59010c6f29be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72353#discussion_r341795282
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colorspacious/default.nix b/pkgs/development/python-modules/colorspacious/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "colorspacious";
> +  version = "1.1.2";
> +  format = "wheel";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    format = "wheel";

```suggestion
```
