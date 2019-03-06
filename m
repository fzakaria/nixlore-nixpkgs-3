From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Trezor luks
Date: Wed, 06 Mar 2019 17:43:26 +0000
Message-ID: <56551.c470204773@nixpkgs.nixlore.dev>
In-Reply-To: <56551@nixpkgs.nixlore.dev>
References: <56551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56551#issuecomment-470204773
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petrkr You can maintain a separate branch of nixpkgs and occasionally rebase your changes on top of channels/nixos-unstable. 

Then you would just do 

```
nixos-rebuild switch -I nixpkgs=$HOME/my-nixpkgs
```
