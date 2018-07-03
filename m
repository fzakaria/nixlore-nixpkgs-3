From: "tasmo" <tasmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add option networking.networkmanager.dynamicHosts
Date: Tue, 03 Jul 2018 11:46:54 +0000
Message-ID: <41715.c402127092@nixpkgs.nixlore.dev>
In-Reply-To: <41715@nixpkgs.nixlore.dev>
References: <41715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41715#issuecomment-402127092
X-GitHub-Login: tasmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After an `nixos-rebuild switch` I get the following error:

```shell
building Nix...
building the system configuration...
error:
Failed assertions:
- To use networking.networkmanager.dynamicHosts you also need to enable
networking.networkmanager.useDnsmasq
```

I tried to set `networking.networkmanager.dynamicHosts.enable = false;` as well as `networking.networkmanager.useDnsmasq = true;` without success.

What do I miss?
