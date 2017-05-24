From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimer: init at 0.2.0
Date: Wed, 24 May 2017 23:03:08 +0000
Message-ID: <26068.rc118385342@nixpkgs.nixlore.dev>
In-Reply-To: <26068.patch.f1c29d83fe7c@nixpkgs.nixlore.dev>
References: <26068@nixpkgs.nixlore.dev> <26068.patch.f1c29d83fe7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26068#discussion_r118385342
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vimer/default.nix b/pkgs/tools/misc/vimer/default.nix
> @@ -0,0 +1,32 @@
> +{ pkgs, stdenv }:

`pkgs` isn't used.
