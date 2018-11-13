From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow cloud-init to support creating btrfs partitions
Date: Tue, 13 Nov 2018 14:26:30 +0000
Message-ID: <50186.c438284329@nixpkgs.nixlore.dev>
In-Reply-To: <50186@nixpkgs.nixlore.dev>
References: <50186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50186#issuecomment-438284329
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a smoking gun, but there's a [covert reinvocation of Nixpkgs here](https://github.com/NixOS/nixpkgs/blob/a5c74762cbe96149673be60b0fcd51632642265e/nixos/tests/cloud-init.nix#L3), which might be part of the problem. That will be gone after implementing a solution for #50301.
