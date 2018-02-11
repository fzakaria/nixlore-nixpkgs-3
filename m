From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to run with nvidia binary driver on unstable and nixpkgs master
Date: Sun, 11 Feb 2018 13:07:06 +0000
Message-ID: <34271.c364750376@nixpkgs.nixlore.dev>
In-Reply-To: <34271@nixpkgs.nixlore.dev>
References: <34271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34271#issuecomment-364750376
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on "works for me", I don't think the nvidia driver is the issue here. Can you remove ~/.local/share/Steam (i.e. `mv ~/.local/share/Steam{,.bak}`) and report back? It looks like the installation dir got screwed up somehow (`/home/cray/.local/share/Steam/steam.sh: line 755: /home/cray/.local/share/Steam/ubuntu12_32/steam: No such file or directory`)
