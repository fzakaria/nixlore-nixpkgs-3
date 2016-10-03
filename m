From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bin bash cleanup
Date: Mon, 03 Oct 2016 17:52:35 +0000
Message-ID: <19125.rc81603290@nixpkgs.nixlore.dev>
In-Reply-To: <19125.patch.aafbd405776e@nixpkgs.nixlore.dev>
References: <19125@nixpkgs.nixlore.dev> <19125.patch.aafbd405776e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19125#discussion_r81603290
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-solaris-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-solaris-wrapper.sh
> @@ -1,4 +1,4 @@
> -#!/bin/bash
> +#!@shell@

I assume `@shell@` points to the shell executable like `stdenv.shell`?  Btw how can I find out how that `@` interpolation works?
