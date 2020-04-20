From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lektor: fix "ImportError: No module named pkg_resources"
Date: Mon, 20 Apr 2020 21:50:44 +0000
Message-ID: <85472.rc411716389@nixpkgs.nixlore.dev>
In-Reply-To: <85472.rc411711272@nixpkgs.nixlore.dev>
References: <85472@nixpkgs.nixlore.dev> <85472.rc411711272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85472#discussion_r411716389
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lektor/default.nix b/pkgs/development/python-modules/lektor/default.nix
> @@ -37,6 +38,8 @@ buildPythonPackage rec {
>      flask pyopenssl ndg-httpsclient

Changed with https://github.com/NixOS/nixpkgs/compare/e4abda30967e1d949ce403613af83f6ef0566feb..4a516c0a9de
