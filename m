From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymumble: init at 0.3.1
Date: Tue, 24 Mar 2020 01:11:37 +0000
Message-ID: <83237.rc396849432@nixpkgs.nixlore.dev>
In-Reply-To: <83237.patch.594506761997@nixpkgs.nixlore.dev>
References: <83237@nixpkgs.nixlore.dev> <83237.patch.594506761997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83237#discussion_r396849432
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymumble/default.nix b/pkgs/development/python-modules/pymumble/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Python 3 version of pymumble, Mumble library used for multiple uses like making mumble bot.";
> +    homepage = "https://github.com/azlux/pymumble";
> +    license = licenses.gpl3;
> +    platforms = platforms.all;

let buildPythonPackage set this platforms
```suggestion
```
