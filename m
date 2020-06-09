From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Docker-related cross-compilation fixes
Date: Tue, 09 Jun 2020 09:26:44 +0000
Message-ID: <68900.c641156545@nixpkgs.nixlore.dev>
In-Reply-To: <68900@nixpkgs.nixlore.dev>
References: <68900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68900#issuecomment-641156545
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nspin do you want to pick this back up and get it merged or should i take over?

i think #50925 is still blocking docker from successfully cross-compiling. i ended up overriding it to `btrfs-progs = null;` for docker, which deactivates the btrfs-support thus the cross-compile succeeds.

cc @Mic92
