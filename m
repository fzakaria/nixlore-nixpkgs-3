From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cartopy cannot find geos library
Date: Mon, 10 Apr 2017 21:24:25 +0000
Message-ID: <24805.c293083496@nixpkgs.nixlore.dev>
In-Reply-To: <24805@nixpkgs.nixlore.dev>
References: <24805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24805#issuecomment-293083496
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related? https://github.com/NixOS/nixpkgs/issues/7307
I think ctypes is trying to load the library at runtime, so somehow I need to set LD_LIBRARY_PATH in my default.nix, preferably without the hash in the /nix/store/..............geos/lib/.

Any ideas?

thanks!
