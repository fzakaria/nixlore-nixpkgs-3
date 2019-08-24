From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stig: init at 0.10.1a0
Date: Sat, 24 Aug 2019 15:40:03 +0000
Message-ID: <67233.rc317365502@nixpkgs.nixlore.dev>
In-Reply-To: <67233.rc317353782@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev> <67233.rc317353782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233#discussion_r317365502
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
> @@ -0,0 +1,49 @@
> +{ lib
> +, fetchFromGitHub
> +, python
> +}:
> +
> +with python.pkgs; buildPythonApplication rec {

Nixpkgs is old; Language and preferences have shifted over time. Also unfortunately different reviewers sometimes have different opinions.

So what I'm saying is you can probably find at least one example of just about anything in nixpkgs ;) If there is a convincing argument for or against something, you should do that. Otherwise, go with the majority of nixpkgs.
