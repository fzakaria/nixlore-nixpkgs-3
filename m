From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs25Macport does not register as an OS X app on OS X
Date: Sun, 12 Mar 2017 16:28:02 +0000
Message-ID: <20514.c285955924@nixpkgs.nixlore.dev>
In-Reply-To: <20514@nixpkgs.nixlore.dev>
References: <20514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20514#issuecomment-285955924
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey folks, i want just to link to a similar discussion [(here)](https://github.com/Homebrew/legacy-homebrew/issues/4635) by homebrew users. It seems not to be a specific issue with nix or nixpkgs. The /nix/store paths as well as the symlinks on ~/.nix-profile/Applications are not searchable by spotlight. You can write you own Autormator script to open emacs and put it under /Applications.
