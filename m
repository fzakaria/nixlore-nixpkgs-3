From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Mon, 19 Feb 2018 15:06:16 +0000
Message-ID: <27688.c366719764@nixpkgs.nixlore.dev>
In-Reply-To: <27688@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#issuecomment-366719764
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully it's not hard to fix, but this breaks NixOS configurations using virtualbox, giving error:

```
The option value `networking.interfaces.vboxnet0.ipv4.addresses' in `/home/will/nixos/nixos/modules/virtualisation/virtualbox-host.nix' is not of type `list of submodules'.
```

@GrahamcOfBorg test virtualbox.headless
