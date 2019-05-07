From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] folly: support macOS
Date: Tue, 07 May 2019 17:19:56 +0000
Message-ID: <59846.rc281737969@nixpkgs.nixlore.dev>
In-Reply-To: <59846.patch.dda658d24f9d@nixpkgs.nixlore.dev>
References: <59846@nixpkgs.nixlore.dev> <59846.patch.dda658d24f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59846#discussion_r281737969
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/folly/macos-10.11.patch b/pkgs/development/libraries/folly/macos-10.11.patch
> @@ -0,0 +1,88 @@
> +--- a/folly/IndexedMemPool.h

I can build `folly` without this patch. Is this for uses in the code built with clang 5?
