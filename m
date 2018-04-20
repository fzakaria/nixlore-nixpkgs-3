From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nix-prefetch-github
Date: Fri, 20 Apr 2018 10:12:37 +0000
Message-ID: <39214.rc183006406@nixpkgs.nixlore.dev>
In-Reply-To: <39214.patch.aca3198c7008@nixpkgs.nixlore.dev>
References: <39214@nixpkgs.nixlore.dev> <39214.patch.aca3198c7008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39214#discussion_r183006406
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nix-prefetch-github/default.nix b/pkgs/build-support/nix-prefetch-github/default.nix
> @@ -0,0 +1,36 @@
> +{ buildPythonApplication

Please pass `python3` or `python3Packages` instead.
