From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-open: init at 1.3.0
Date: Sun, 16 Apr 2017 12:15:14 +0000
Message-ID: <24938.rc111683221@nixpkgs.nixlore.dev>
In-Reply-To: <24938.patch.cb624198e8a0@nixpkgs.nixlore.dev>
References: <24938@nixpkgs.nixlore.dev> <24938.patch.cb624198e8a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24938#discussion_r111683221
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-open/default.nix b/pkgs/applications/version-management/git-and-tools/git-open/default.nix
> @@ -0,0 +1,29 @@
> +{stdenv, git, fetchFromGitHub, ...}:

Nit: please do not use `...` in package expressions; they should normally declare all required params and nothing more.
