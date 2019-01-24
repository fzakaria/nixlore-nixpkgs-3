From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: init at 0.24.3
Date: Thu, 24 Jan 2019 15:23:27 +0000
Message-ID: <54530.c457236098@nixpkgs.nixlore.dev>
In-Reply-To: <54530@nixpkgs.nixlore.dev>
References: <54530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54530#issuecomment-457236098
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nope, never saw it while playing around a little with dvc using `nix-review pr 54530`.

I can reproduce the message @CMCDragonkai is seeing when executing `dvc` like `result/bin/dvc` but not from within a `nix-shell`, which is probably why you didn't see it with `nix-review`.
