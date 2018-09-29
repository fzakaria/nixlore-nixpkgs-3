From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 4.0.2 -> 4.0.5
Date: Sat, 29 Sep 2018 13:14:29 +0000
Message-ID: <47512.c425644447@nixpkgs.nixlore.dev>
In-Reply-To: <47512@nixpkgs.nixlore.dev>
References: <47512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47512#issuecomment-425644447
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it only segfault for me?

```console
$ nix-shell -p gitkraken
[nix-shell:~/git/nixpkgs]$ gitkraken
Segmentation fault (core dumped)
```
