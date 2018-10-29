From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tmux: fix tmux sha256 hash
Date: Mon, 29 Oct 2018 14:58:10 +0000
Message-ID: <49327.c433942675@nixpkgs.nixlore.dev>
In-Reply-To: <49327@nixpkgs.nixlore.dev>
References: <49327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49327#issuecomment-433942675
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange that we seem to get different results. On my local linux machine the new hash looks correct:

```
$ nix-prefetch-url https://github.com/tmux/tmux/archive/2.8.tar.gz --unpack
unpacking...
path is '/nix/store/vffvjc24xxvjywpqmcsns7lfin7wr68q-2.8.tar.gz'
1fy87wvxn7r7jzqapvjisc1iizic3kxqk2lv83giqmw1y4g3s7rl
```
