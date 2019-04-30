From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-audit: init at 1.7.0
Date: Tue, 30 Apr 2019 23:15:49 +0000
Message-ID: <60519.rc279970783@nixpkgs.nixlore.dev>
In-Reply-To: <60519.rc279963703@nixpkgs.nixlore.dev>
References: <60519@nixpkgs.nixlore.dev> <60519.rc279963703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60519#discussion_r279970783
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ssh-audit/default.nix b/pkgs/tools/security/ssh-audit/default.nix
> @@ -0,0 +1,55 @@
> +{ fetchFromGitHub, python3Packages, stdenv }:
> +
> +python3Packages.buildPythonPackage rec {

Didn't see that, thanks!
