From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: fix bad interaction with python3
Date: Sun, 05 May 2019 09:04:27 +0000
Message-ID: <60929.c489406269@nixpkgs.nixlore.dev>
In-Reply-To: <60929@nixpkgs.nixlore.dev>
References: <60929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60929#issuecomment-489406269
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you would want to run `nix run` instead of `nix-shell` so the setup hooks don't get executed.
