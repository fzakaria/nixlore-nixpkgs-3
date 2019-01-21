From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 22:30:44 +0000
Message-ID: <54425.rc249594192@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r194779062@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r194779062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249594192
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sr-ht/disable-npm-install.patch b/pkgs/applications/version-management/sr-ht/disable-npm-install.patch
> @@ -0,0 +1,15 @@
> [...]
> +@@ -5,8 +5,8 @@ import glob
> + import os
> + import sys
> + 
> +-if subprocess.call(["npm", "i"], cwd="srht") != 0:
> +-    sys.exit(1)
> ++# if subprocess.call(["npm", "i"], cwd="srht") != 0:
> ++#     sys.exit(1)

No need to comment the lines out, just delete them.
