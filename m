From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtile should not use LD_LIBRARY_PATH
Date: Mon, 23 Nov 2015 09:28:43 +0000
Message-ID: <11219.c158886104@nixpkgs.nixlore.dev>
In-Reply-To: <11219@nixpkgs.nixlore.dev>
References: <11219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11219#issuecomment-158886104
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[avn@bulldozer:pts/18]~% nix-store -qR /nix/store/75b1vkjfia3x6qwn7j592ypg33xj1vjh-zathura-core-0.3.3 | grep gtk                                                                             ~
/nix/store/rwcwfdghyxxl9jzznly23y29iaz438i3-gtk+3-3.18.4
```
