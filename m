From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails with "xsltproc: cannot execute binary file: Exec format error" after last upgrade
Date: Sat, 18 Apr 2015 23:27:11 +0000
Message-ID: <7339.c94213206@nixpkgs.nixlore.dev>
In-Reply-To: <7339@nixpkgs.nixlore.dev>
References: <7339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7339#issuecomment-94213206
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok I finally resolved the problem the brutal way: switching to the stable channel, running `nix-collect-garbage -d`, switching back to the unstable channel
