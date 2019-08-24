From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stig: init at 0.10.1a0
Date: Sat, 24 Aug 2019 10:55:06 +0000
Message-ID: <67233.rc317353800@nixpkgs.nixlore.dev>
In-Reply-To: <67233.patch.a440dfa1cf79@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev> <67233.patch.a440dfa1cf79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233#discussion_r317353800
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
> @@ -0,0 +1,49 @@
> +{ lib
> +, fetchFromGitHub
> +, python

This is using `python2`. Is that on purpose? It would be better to use py3 if possible, or be explicit about using py2 otherwise.
