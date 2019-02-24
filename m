From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WireGuard with Networkd: netdev could not be created: Operation not supported
Date: Sun, 24 Feb 2019 11:47:13 +0000
Message-ID: <51874.c466766568@nixpkgs.nixlore.dev>
In-Reply-To: <51874@nixpkgs.nixlore.dev>
References: <51874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51874#issuecomment-466766568
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this config doesn't even mention the wireguard package, i don't see how it would work in the first place. 

What happens if you add

```
boot.extraModulePackages = [ kernel.wireguard ];
```
 to this config?
