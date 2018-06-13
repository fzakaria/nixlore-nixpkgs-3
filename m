From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC/RDY] flent: add manpage + init http-getter
Date: Wed, 13 Jun 2018 14:30:34 +0000
Message-ID: <41614.rc195105096@nixpkgs.nixlore.dev>
In-Reply-To: <41614.rc194270876@nixpkgs.nixlore.dev>
References: <41614@nixpkgs.nixlore.dev> <41614.rc194270876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41614#discussion_r195105096
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flent/default.nix b/pkgs/applications/networking/flent/default.nix
> @@ -1,4 +1,33 @@
> -{ stdenv, buildPythonApplication, fetchFromGitHub, matplotlib, netperf, procps, pyqt5 }:
> +{ stdenv, buildPythonApplication, fetchFromGitHub, matplotlib, netperf, procps, pyqt5
> +, makeWrapper, iperf2
> +, withMan ? true, sphinx ? null

I received different feedback on other PRs but I definitely agree we should encourage manpages so I build it by default.
