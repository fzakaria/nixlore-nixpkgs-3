From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env -iA nixos.pinentry_qt5` installs `pinentry` instead of pinentry_qt5
Date: Tue, 21 Apr 2020 20:44:00 +0000
Message-ID: <85712.c617404261@nixpkgs.nixlore.dev>
In-Reply-To: <85712@nixpkgs.nixlore.dev>
References: <85712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85712#issuecomment-617404261
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `programs.gnupg.agent.enable` and *not* installing pinentry by hand fixes the issue. Although I do not understand why, because there is no pinenty in the PATH.
