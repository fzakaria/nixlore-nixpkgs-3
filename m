From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsPackages.lua-mode fails to build (again)
Date: Sun, 05 Jan 2020 17:57:40 +0000
Message-ID: <75714.c570933292@nixpkgs.nixlore.dev>
In-Reply-To: <75714@nixpkgs.nixlore.dev>
References: <75714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75714#issuecomment-570933292
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@endgame I messed up with the hashes and that's why I had the failure in the code I posted.

Apparently I can build the package OK with the code posted in this issue (minus the wrong hashes) but it fails when I build it for my emacs environment (`emacsWithPackages` etc...), since at the moment I have the old nixos stable and the latest channels, there might be something wrong with my setup, but I haven't had time to look into that yet.
