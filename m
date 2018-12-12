From: "glasserc" <glasserc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME keyboard shortcuts settings incomplete
Date: Wed, 12 Dec 2018 17:33:57 +0000
Message-ID: <19590.c446674454@nixpkgs.nixlore.dev>
In-Reply-To: <19590@nixpkgs.nixlore.dev>
References: <19590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19590#issuecomment-446674454
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get it to work using `env XDG_DATA_DIRS=(nix-build -A gnome3.mutter '<nixpkgs>')/share:$XDG_DATA_DIRS gnome-control-center keyboard`.
