From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: fix modules
Date: Sat, 03 Feb 2018 19:02:51 +0000
Message-ID: <33069.c362845287@nixpkgs.nixlore.dev>
In-Reply-To: <33069@nixpkgs.nixlore.dev>
References: <33069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33069#issuecomment-362845287
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `NIX_PATH` points to my local `nixpkgs`.

```
[root@nixos:~/devel/nixpkgs]# echo $NIX_PATH
nixpkgs=/root/devel/nixpkgs:nixos-config=/etc/nixos/configuration.nix
```

You can look in the lightyear derivation and see that it sets platforms! I don't know what else to suggest sorry.
