From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please include `vi` in minimal install image.
Date: Tue, 01 Nov 2016 13:05:31 +0000
Message-ID: <20013.c257561529@nixpkgs.nixlore.dev>
In-Reply-To: <20013@nixpkgs.nixlore.dev>
References: <20013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20013#issuecomment-257561529
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why we would want to have `vi` or `vim` in `systemPackages`. That would mean that any NixOS installation automatically had both `nano` and `vi(m)` installed (and of course, you are using emacs then…).

The minimal iso does require network access anyways, so why not just `nix-env -iA nixos.vim`?
