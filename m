From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make nixos.stateVersion mandatory
Date: Mon, 05 Aug 2019 22:36:10 +0000
Message-ID: <65314.c518427054@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314#issuecomment-518427054
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One can use NixOS without `systemd-timesyncd`. There are, at the very least, `ntpd` and `chrony` modules doing the same thing (the latter one is much simpler source-vise, yet also much more advanced, with automatic clock drift calculations and etc, btw).

Thus, I still vote for per-module warning (regardless of the actual implementation, the list proposal above sounds nice, though).
