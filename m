From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make symlinks that refer to the same output relative
Date: Mon, 05 Dec 2022 22:11:35 +0000
Message-ID: <74253.rc1040153950@nixpkgs.nixlore.dev>
In-Reply-To: <74253.rc1039969724@nixpkgs.nixlore.dev>
References: <74253@nixpkgs.nixlore.dev> <74253.rc1039969724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74253#discussion_r1040153950
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-symlinks-relative.sh b/pkgs/build-support/setup-hooks/make-symlinks-relative.sh
> @@ -0,0 +1,28 @@
> +fixupOutputHooks+=(_makeSymlinksRelative)

#204692
