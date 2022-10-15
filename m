From: "wolfsprite" <wolfsprite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Baloo file indexer runs at 100% CPU
Date: Sat, 15 Oct 2022 21:18:49 +0000
Message-ID: <81131.c1279834206@nixpkgs.nixlore.dev>
In-Reply-To: <81131@nixpkgs.nixlore.dev>
References: <81131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81131#issuecomment-1279834206
X-GitHub-Login: wolfsprite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to still be an issue, at least in my case where I enabled syncthing to sync with someone that has lots of files. 
Took a while to figure out what was locking up my system since my system kept locking up. :(

(to confirm, baloo was at the top of htop using significant amount of CPU with multiple processes, even after I had ended the syncthing process)
