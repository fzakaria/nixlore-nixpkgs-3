From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra job for Darwin isn't building/caching enough to avoid builds for nix-shell
Date: Mon, 04 Jan 2016 14:19:38 +0000
Message-ID: <12134.c168688882@nixpkgs.nixlore.dev>
In-Reply-To: <12134@nixpkgs.nixlore.dev>
References: <12134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12134#issuecomment-168688882
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Err yeah, sorry, I meant `nix-build <nixpkgs> -A python`. It's a brand new machine with nothing in the store and no git checkout of nixpkgs.

I'm guessing `nix-shell` wants assorted build tools, and `python` happens to be cached already? I can get you a full transcript from a brand new machine if you'd like (this is just a VM with a snapshot I can revert back to at any time).
