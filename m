From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yakuake: fails to launch when installed as user and as part of system configuration
Date: Sat, 07 Apr 2018 07:22:10 +0000
Message-ID: <38455.c379442015@nixpkgs.nixlore.dev>
In-Reply-To: <38455@nixpkgs.nixlore.dev>
References: <38455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38455#issuecomment-379442015
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I didn't build it with nix-build... I was working on NixOS 18.03 where I was installin' the ol' fashion way with either nix-env (which is what I did when I installed it as user), or system rebuilds (which is what I did with that configuration file I linked...). I think that's what I said I did from the start, but maybe somehow doing this is actually running nix-build in the background and that's what you're thinking?
