From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Feature/git annex remote google
Date: Tue, 18 Sep 2018 17:12:59 +0000
Message-ID: <46554.rc218518818@nixpkgs.nixlore.dev>
In-Reply-To: <46554.patch.456d8767ecad@nixpkgs.nixlore.dev>
References: <46554@nixpkgs.nixlore.dev> <46554.patch.456d8767ecad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46554#discussion_r218518818
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix b/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix
> @@ -0,0 +1,22 @@
> +#{ stdenv, pythonPackages, fetchPypi, rclone, makeWrapper }:

remove
