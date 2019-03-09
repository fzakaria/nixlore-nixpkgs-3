From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure waagent: 2.0 -> 2.2.36
Date: Sat, 09 Mar 2019 13:16:11 +0000
Message-ID: <56986.c471176094@nixpkgs.nixlore.dev>
In-Reply-To: <56986@nixpkgs.nixlore.dev>
References: <56986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56986#issuecomment-471176094
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed, this `azure-waagent` package is not even defined in `pkgs/top-level/all-packages.nix`, so it doesn't get built by hydra and we can't tell the bot here to build it. Can you move it there so it's a normal package?
