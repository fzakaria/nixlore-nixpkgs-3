From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hachoir: init at 3.1.1
Date: Thu, 31 Mar 2022 19:53:07 +0000
Message-ID: <70354.rc839967076@nixpkgs.nixlore.dev>
In-Reply-To: <70354.patch.bd7b1aa4e207@nixpkgs.nixlore.dev>
References: <70354@nixpkgs.nixlore.dev> <70354.patch.bd7b1aa4e207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70354#discussion_r839967076
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hachoir/default.nix b/pkgs/development/python-modules/hachoir/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      ++ (optional wxPythonSupport wxPython_4_0)
> +      ++ (optional gtkSupport pygobject3)
> +      ++ (optional qtSupport pyqt4);
> +
> +  meta = with lib; {
> +    description = "Package of Hachoir parsers used to open binary files";
> +    homepage    = "http://hachoir.readthedocs.io/en/latest/install.html";
> +    license     = lib.licenses.gpl2;

```suggestion
    homepage = "http://hachoir.readthedocs.io/en/latest/install.html";
    license = lib.licenses.gpl2;
```
Why the extra whitespace?
