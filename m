From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pillow: 3.2 -> 3.3
Date: Tue, 16 Aug 2016 14:49:00 +0000
Message-ID: <17773.c240125622@nixpkgs.nixlore.dev>
In-Reply-To: <17773@nixpkgs.nixlore.dev>
References: <17773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17773#issuecomment-240125622
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you might want to check how `nox-review` calls `nix-build` and then call `nix-build` like that yourself but with `-k` or `--keep-going` added.
