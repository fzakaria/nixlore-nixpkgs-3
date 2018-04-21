From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksndiamonds: 4.0.1.4 -> 4.1.0.0
Date: Sat, 21 Apr 2018 12:00:37 +0000
Message-ID: <39192.c383289741@nixpkgs.nixlore.dev>
In-Reply-To: <39192@nixpkgs.nixlore.dev>
References: <39192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39192#issuecomment-383289741
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

segfaults on my machine:

```
[nix-shell:~/git/nixpkgs]$ /nix/store/v9jwi4ziz6yaxhvlrfz6zlx07bdrmsmw-rocksndiamonds-4.1.0.0/bin/rocksndiamonds
rocksndiamonds: warning: configuration file '/home/joerg/.rocksndiamonds/cache/artworkinfo.cache' is empty
rocksndiamonds: warning: no game controller base mappings found
rocksndiamonds: warning: SDL_CreateRenderer() failed: Couldn't find matching render driver
Segmentation fault (core dumped)
```
