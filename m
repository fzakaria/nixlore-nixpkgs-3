From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2019.07.16 -> 2019.07.27
Date: Sat, 27 Jul 2019 11:05:19 +0000
Message-ID: <65443.c515675788@nixpkgs.nixlore.dev>
In-Reply-To: <65443@nixpkgs.nixlore.dev>
References: <65443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65443#issuecomment-515675788
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine under `nix-review`, however `youtube-dl` failed for me until I unset `PYTHONPATH`, which seems unrelated to this change but I don't get the same issue with `nix-shell -p youtube-dl`.
