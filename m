From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Add services file for taskwarrior server service
Date: Sun, 27 Sep 2015 13:24:06 +0000
Message-ID: <7771.c143550657@nixpkgs.nixlore.dev>
In-Reply-To: <7771@nixpkgs.nixlore.dev>
References: <7771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7771#issuecomment-143550657
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Failed at step USER spawning /nix/store/a28ndnpb1l4z7p2mp7kn7via1j8bbr62-unit-script/bin/taskserver-pre-start: No such process`

That's because the NixOS module doesn't create a `taskd` user.
