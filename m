From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qscintilla: enable for python3
Date: Tue, 29 Jan 2019 22:07:24 +0000
Message-ID: <54834.rc252038129@nixpkgs.nixlore.dev>
In-Reply-To: <54834.patch.6c2bb2a3d067@nixpkgs.nixlore.dev>
References: <54834@nixpkgs.nixlore.dev> <54834.patch.6c2bb2a3d067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54834#discussion_r252038129
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
> @@ -0,0 +1,34 @@
> +{ pkgs, buildPythonPackage, qscintillaCpp,
> +  lndir, sip, python, pyqt5 }:
> +buildPythonPackage rec {
> +  name = "qscintilla-${version}";

```suggestion
  pname = "qscintilla";
```
