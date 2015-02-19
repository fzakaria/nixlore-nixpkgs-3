From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go build seems to operate entirely in its $out directory, preventing debugging
Date: Thu, 19 Feb 2015 21:23:35 +0000
Message-ID: <6462.c75138947@nixpkgs.nixlore.dev>
In-Reply-To: <6462@nixpkgs.nixlore.dev>
References: <6462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6462#issuecomment-75138947
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is go itself, not a go package, and at least in my branch (up to date with master as of yesterday), `1.4.nix` doesn't use `buildGoPackage` for the compiler itself.
