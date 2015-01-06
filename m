From: "brendanlong" <brendanlong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Update to 1.4
Date: Tue, 06 Jan 2015 19:52:06 +0000
Message-ID: <5598.c68922746@nixpkgs.nixlore.dev>
In-Reply-To: <5598@nixpkgs.nixlore.dev>
References: <5598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5598#issuecomment-68922746
X-GitHub-Login: brendanlong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/frmyf8fdq5xhm035mr87wn6kj0c278g7-stdenv/setup: line 864: 14536 Killed                  nix-instantiate --eval --strict --show-trace ./maintainers/scripts/find-tarballs.nix > /dev/null

I have no idea why this failed. It looks like an automated timeout killed it for taking too long or something?
