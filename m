From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FreeOrion 0.4.7.1 -> 0.4.8
Date: Sun, 02 Sep 2018 13:49:11 +0000
Message-ID: <45943.c417932187@nixpkgs.nixlore.dev>
In-Reply-To: <45943@nixpkgs.nixlore.dev>
References: <45943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45943#issuecomment-417932187
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, newer is better. But truth is that it is because of this:

```
[1] milan@nixos> nix-prefetch-git --url https://github.com/freeorion/freeorion.git --rev "v0.4.8"                    /etc/nixos/nixpkgs
Bad commit hash or bad reference.
```

I have no idea how prefetch is supposed to be used now to fetch anything other than master...
It used to work as I would expect, but it does not anymore.
