From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Tue, 31 Mar 2015 05:53:07 +0000
Message-ID: <6952.c87948075@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-87948075
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildInputs typically does more than just adding packages to PATH. See https://nixos.org/nixpkgs/manual/#ssec-stdenv-attributes.

I guess ct-ng needs to see pkg-config and $PKG_CONFIG_PATH at runtime, to find ncurses compile flags.
