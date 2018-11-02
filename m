From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_8_9: init at 8.9+beta1
Date: Fri, 02 Nov 2018 09:39:02 +0000
Message-ID: <49639.rc230315724@nixpkgs.nixlore.dev>
In-Reply-To: <49639.patch.9c345b5e4ab5@nixpkgs.nixlore.dev>
References: <49639@nixpkgs.nixlore.dev> <49639.patch.9c345b5e4ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49639#discussion_r230315724
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -1,6 +1,5 @@
>  { lib, callPackage, newScope, recurseIntoAttrs
>  , gnumake3

The `gnumake3` parameter can be removed too.
