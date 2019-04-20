From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate-config.pl does not work well with boot.kernelPatches.extraConfig
Date: Sat, 20 Apr 2019 03:18:06 +0000
Message-ID: <59914.c485054322@nixpkgs.nixlore.dev>
In-Reply-To: <59914@nixpkgs.nixlore.dev>
References: <59914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59914#issuecomment-485054322
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, what does this mean?

```
error: option not set correctly: USB_NET_DRIVERS (wanted 'y', got 'm')
```

Yes, if I write `USB_NET_DRIVERS y` into `extraConfig`, then I really do want `y`!

Am I misunderstanding this?
