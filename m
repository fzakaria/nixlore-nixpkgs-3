From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brainworkshop: init at 2020-03-10
Date: Sun, 15 Mar 2020 22:20:59 +0000
Message-ID: <82220.rc392718934@nixpkgs.nixlore.dev>
In-Reply-To: <82220.patch.a7f16fa56e94@nixpkgs.nixlore.dev>
References: <82220@nixpkgs.nixlore.dev> <82220.patch.a7f16fa56e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82220#discussion_r392718934
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/brainworkshop/default.nix b/pkgs/games/brainworkshop/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, lib, fetchFromGitHub, python36 }:

Is there a reason to hardcode `python36` instead of just `python3` ?
