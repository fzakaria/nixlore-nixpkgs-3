From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QGIS: 2.18.17 -> 3.0.1 plus required libs
Date: Wed, 28 Mar 2018 23:27:12 +0000
Message-ID: <38022.rc177918601@nixpkgs.nixlore.dev>
In-Reply-To: <38022@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022#discussion_r177918601
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qscintilla-pyqt5-widgets.patch b/pkgs/top-level/qscintilla-pyqt5-widgets.patch
> @@ -0,0 +1,12 @@
> +diff -u -r orig/Python/configure.py QScintilla_gpl-2.10.3/Python/configure.py

This definitely cannot be in top-level. Should go to `pkgs/development/python-modules/qscintilla/`.
