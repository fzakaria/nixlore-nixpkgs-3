From: "bhmiller" <bhmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pants: 1.3.0 -> 1.4.0
Date: Mon, 26 Mar 2018 12:43:08 +0000
Message-ID: <37797.rc177075095@nixpkgs.nixlore.dev>
In-Reply-To: <37797.patch.58d520b82425@nixpkgs.nixlore.dev>
References: <37797@nixpkgs.nixlore.dev> <37797.patch.58d520b82425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37797#discussion_r177075095
X-GitHub-Login: bhmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/pants/default.nix b/pkgs/development/tools/build-managers/pants/default.nix
> @@ -24,10 +24,10 @@ in buildPythonApplication rec {
> [...]
> -    twitter-common-collections setproctitle setuptools six ansicolors
> -    packaging pathspec scandir twitter-common-dirutil psutil requests
> -    pystache pex docutils markdown pygments twitter-common-confluence
> -    fasteners coverage pywatchman futures cffi
> +    twitter-common-collections setproctitle ansicolors packaging pathspec
> +    scandir twitter-common-dirutil psutil requests pystache pex docutils
> +    markdown pygments twitter-common-confluence fasteners pywatchman
> +    futures cffi subprocess32 contextlib2 faulthandler pyopenssl

pared down propagatedBuildInputs to only what the build said it needed.
