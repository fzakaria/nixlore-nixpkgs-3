From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Clean up dynamic linking with x86 multilib
Date: Fri, 29 Sep 2017 00:07:31 +0000
Message-ID: <29568.rc141764709@nixpkgs.nixlore.dev>
In-Reply-To: <29568.rc141763766@nixpkgs.nixlore.dev>
References: <29568@nixpkgs.nixlore.dev> <29568.rc141763766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29568#discussion_r141764709
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
> @@ -71,8 +71,18 @@ declare -a libDirs
>  declare -A libs
>  relocatable=

I'm surprised I didn't hit that with `set -u`.
