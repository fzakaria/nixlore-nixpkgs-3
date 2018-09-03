From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thonny: init at 3.0.0b3
Date: Mon, 03 Sep 2018 21:37:16 +0000
Message-ID: <45632.rc214757109@nixpkgs.nixlore.dev>
In-Reply-To: <45632.rc214239577@nixpkgs.nixlore.dev>
References: <45632@nixpkgs.nixlore.dev> <45632.rc214239577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45632#discussion_r214757109
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/thonny/default.nix b/pkgs/applications/editors/thonny/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, fetchFromBitbucket, python3 }:

The homepage states that it 'comes with Python 3", I could not find any reference of support for Python 2 in the documentation or anywhere else.
