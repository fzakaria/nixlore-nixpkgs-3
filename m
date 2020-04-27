From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zramSwap.enable doesn't work with nixos-rebuild build-vm
Date: Mon, 27 Apr 2020 16:07:53 +0000
Message-ID: <86061.c620081820@nixpkgs.nixlore.dev>
In-Reply-To: <86061@nixpkgs.nixlore.dev>
References: <86061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86061#issuecomment-620081820
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try to add
```
swapDevices = [ ]
```

to your configuration.nix to see if that helps?
