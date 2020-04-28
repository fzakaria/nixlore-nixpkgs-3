From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] coreutils: 8.31 -> 8.32
Date: Tue, 28 Apr 2020 22:36:04 +0000
Message-ID: <85953.rc416964957@nixpkgs.nixlore.dev>
In-Reply-To: <85953.patch.5dcc50488a6a@nixpkgs.nixlore.dev>
References: <85953@nixpkgs.nixlore.dev> <85953.patch.5dcc50488a6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85953#discussion_r416964957
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -17,21 +17,14 @@ with lib;

Drop `bison` from argument list
