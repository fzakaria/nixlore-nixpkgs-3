From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.exa fails to compile on macOS
Date: Wed, 28 Feb 2018 23:49:29 +0000
Message-ID: <36140.c369424214@nixpkgs.nixlore.dev>
In-Reply-To: <36140@nixpkgs.nixlore.dev>
References: <36140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36140#issuecomment-369424214
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Interesting. Uninstalling CMake from MacPorts and installing it via Nix instead caused the git2-rs problem to go away. Now I'm doubly-surprised that the Nix package is broken, because I would have expected it to be using Nix's CMake anyway.~~

~~Is Nix not sanitizing the PATH properly?~~
