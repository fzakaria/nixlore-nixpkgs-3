From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support nested user chrootenv environments
Date: Thu, 30 May 2019 11:30:18 +0000
Message-ID: <61740.rc288954990@nixpkgs.nixlore.dev>
In-Reply-To: <61740.patch.06f27dc2e932@nixpkgs.nixlore.dev>
References: <61740@nixpkgs.nixlore.dev> <61740.patch.06f27dc2e932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61740#discussion_r288954990
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
> @@ -18,17 +18,34 @@
>  #include <sys/stat.h>

You can remove the `#include <ftw.h>` above this (can't review that line unfortunately)
