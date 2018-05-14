From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flent: init at 1.2.2
Date: Mon, 14 May 2018 15:41:44 +0000
Message-ID: <40506.rc188001679@nixpkgs.nixlore.dev>
In-Reply-To: <40506.patch.b14f809bb101@nixpkgs.nixlore.dev>
References: <40506@nixpkgs.nixlore.dev> <40506.patch.b14f809bb101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40506#discussion_r188001679
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flent/default.nix b/pkgs/applications/networking/flent/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, buildPythonApplication, fetchFromGitHub, matplotlib, netperf, procps, pyqt5 }:
> +
> +buildPythonApplication rec {
> +  name = "flent-${version}";
> +  version = "1.2.2";

pname="flent"
version=...
are enough, buildPythonApplication will generate the name
