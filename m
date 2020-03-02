From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zerotierone: prevent systemd from changing MAC address
Date: Mon, 02 Mar 2020 04:18:38 +0000
Message-ID: <77405.c593211109@nixpkgs.nixlore.dev>
In-Reply-To: <77405@nixpkgs.nixlore.dev>
References: <77405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77405#issuecomment-593211109
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes

Basically, check out the branch, `git cherry-pick -x <original hash>`, and open a PR against the branch.
