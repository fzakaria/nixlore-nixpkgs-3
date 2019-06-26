From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kitty` complains about missing EGL under Wayland
Date: Wed, 26 Jun 2019 20:10:30 +0000
Message-ID: <61470.c506026431@nixpkgs.nixlore.dev>
In-Reply-To: <61470@nixpkgs.nixlore.dev>
References: <61470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61470#issuecomment-506026431
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is your patch still required in the latest version? That may have changed because of https://github.com/kovidgoyal/kitty/commit/277f43aed6760d652e0e4dd741a5ce326bdad3b1. If it is still required, then you may want to make it available for all users installing kitty using nix.
