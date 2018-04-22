From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Oni (react based IDE)
Date: Sun, 22 Apr 2018 22:49:44 +0000
Message-ID: <38231.c383418546@nixpkgs.nixlore.dev>
In-Reply-To: <38231@nixpkgs.nixlore.dev>
References: <38231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-383418546
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too have encountered this issue, probably should have looked here first but I also ended up discovering yarn2nix and getting the same problems. I also tried to install all the dependencies into my user profile and manually run the yarn commands myself so I can start getting used to Oni however this also fails due to <node_version.h> missing when node package is installed.
