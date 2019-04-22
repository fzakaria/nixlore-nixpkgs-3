From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjournalctl: init at 2018-11-25
Date: Mon, 22 Apr 2019 22:36:57 +0000
Message-ID: <55762.rc277461887@nixpkgs.nixlore.dev>
In-Reply-To: <55762.rc273292703@nixpkgs.nixlore.dev>
References: <55762@nixpkgs.nixlore.dev> <55762.rc273292703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55762#discussion_r277461887
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qjournalctl/default.nix b/pkgs/applications/misc/qjournalctl/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, qtbase, qmake }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "qjournalctl";
> +  version = "2018-11-25";

I hate adding `unstable`.  :imp: 

But that is *not* what this PR is about, and I'll add it shortly :).  Thanks!
