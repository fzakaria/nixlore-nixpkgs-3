From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 1.0 -> 1.1.1
Date: Tue, 04 Jun 2019 12:17:42 +0000
Message-ID: <62608.r245405373@nixpkgs.nixlore.dev>
In-Reply-To: <62608@nixpkgs.nixlore.dev>
References: <62608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62608#pullrequestreview-245405373
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Also: Please use `nix-review` to verify that the wlroots update doesn't break other builds (at least Waybar depends on wlroots as well).

And we have to find a solution for `swaybg` before we merge this.
