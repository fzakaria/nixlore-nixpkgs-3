From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option broken and 18.09 beta
Date: Wed, 03 Oct 2018 14:09:57 +0000
Message-ID: <47722.c426651768@nixpkgs.nixlore.dev>
In-Reply-To: <47722@nixpkgs.nixlore.dev>
References: <47722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47722#issuecomment-426651768
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Output on my system:

```
Value:
true

Default:
true

Example:
error: attribute 'example' missing

Description:

"Whether to use DHCP to obtain an IP address and other\nconfiguration for all network interfaces that are not manually\nconfigured.\n"

Declared by:
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/tasks/network-interfaces.nix"

Defined by:
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/tasks/network-interfaces.nix"
```

(Not suggesting that there is no issue, btw. )
