From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg-config needs prefixes and wrappper like cc and binutils
Date: Mon, 27 Apr 2020 02:01:20 +0000
Message-ID: <86077.c619668278@nixpkgs.nixlore.dev>
In-Reply-To: <86077@nixpkgs.nixlore.dev>
References: <86077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86077#issuecomment-619668278
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding a note here to remove this workaround if support for prefixed `pkg-config` is merged into `nixpkgs`:
https://github.com/NixOS/nixpkgs/blob/92d9d07c61d06c044af0261ab1741340151e4d3b/pkgs/development/libraries/ffmpeg/generic.nix#L166
