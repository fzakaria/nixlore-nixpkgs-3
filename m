From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdocker: init at unstable-2018-07-17
Date: Thu, 19 Jul 2018 07:02:01 +0000
Message-ID: <43686.rc203619792@nixpkgs.nixlore.dev>
In-Reply-To: <43686.patch.213743d4d073@nixpkgs.nixlore.dev>
References: <43686@nixpkgs.nixlore.dev> <43686.patch.213743d4d073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43686#discussion_r203619792
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rdocker/default.nix b/pkgs/development/tools/rdocker/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchFromGitHub, makeWrapper, openssh, ... }:

Could you remove `...` arg?
