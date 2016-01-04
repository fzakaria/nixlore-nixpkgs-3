From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra job for Darwin isn't building/caching enough to avoid builds for nix-shell
Date: Mon, 04 Jan 2016 14:18:18 +0000
Message-ID: <12134.c168688616@nixpkgs.nixlore.dev>
In-Reply-To: <12134@nixpkgs.nixlore.dev>
References: <12134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12134#issuecomment-168688616
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are they using the same Nixpkgs? What does `nix-build <nixpkgs> -A python` do?
