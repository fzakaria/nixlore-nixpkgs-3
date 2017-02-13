From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgjwt: init at 0.0.1
Date: Mon, 13 Feb 2017 21:44:16 +0000
Message-ID: <22644.rc100906123@nixpkgs.nixlore.dev>
In-Reply-To: <22644.rc100668593@nixpkgs.nixlore.dev>
References: <22644@nixpkgs.nixlore.dev> <22644.rc100668593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22644#discussion_r100906123
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pgjwt/default.nix b/pkgs/servers/sql/postgresql/pgjwt/default.nix
> @@ -0,0 +1,24 @@
> +{stdenv, fetchgit}:

I wish we have formatting tool :-) I'll fix
