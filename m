From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm background config broken
Date: Sat, 30 Jan 2016 22:47:00 +0000
Message-ID: <12684.c177324206@nixpkgs.nixlore.dev>
In-Reply-To: <12684@nixpkgs.nixlore.dev>
References: <12684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12684#issuecomment-177324206
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging @ocharles & @wkennington
services.xserver.displayManager.lightdm.background fails to set background colour.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/lightdm.nix#L89

I believe :

```
type = types.string;
```

may resolve?
