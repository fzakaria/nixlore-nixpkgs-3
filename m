From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd: don't install home.conf example
Date: Sun, 19 Apr 2020 21:31:55 +0000
Message-ID: <85368.c616228422@nixpkgs.nixlore.dev>
In-Reply-To: <85368@nixpkgs.nixlore.dev>
References: <85368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85368#issuecomment-616228422
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I think #85371 should allow overriding things and be merged first.

We should check back with upstream why `/srv` was added to `home.conf`.
This probably should be in a distro-specific file, or a `fhs.conf` file, but certainly not in `home.conf`.
