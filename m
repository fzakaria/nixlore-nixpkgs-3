From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: enable PGRP_PIPE when building on recent kernels as well #77055
Date: Tue, 07 Jan 2020 19:33:09 +0000
Message-ID: <77196.rc363913865@nixpkgs.nixlore.dev>
In-Reply-To: <77196@nixpkgs.nixlore.dev>
References: <77196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77196#discussion_r363913865
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/pgrp-pipe.patch b/pkgs/shells/bash/pgrp-pipe.patch
> @@ -0,0 +1,24 @@
> +Common subdirectories: ./CWRU and ../bash-4.4-fixed/CWRU

"Common subdirectories" lines can be removed
