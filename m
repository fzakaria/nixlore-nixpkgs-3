From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build 32-bit json-glib on machine with large XFS filesystem
Date: Tue, 06 Sep 2022 08:21:21 +0000
Message-ID: <68241.c1237817752@nixpkgs.nixlore.dev>
In-Reply-To: <68241@nixpkgs.nixlore.dev>
References: <68241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68241#issuecomment-1237817752
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out cmake sets that as well (but with a more precise match than matching i686-linux):
https://github.com/NixOS/nixpkgs/blob/b34a4df857420eb045cde051d1d3e248bf8b02a6/pkgs/development/tools/build-managers/cmake/default.nix#L114-L118
