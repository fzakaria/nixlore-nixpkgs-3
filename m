From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy390 Needed
Date: Sun, 02 Dec 2018 12:58:39 +0000
Message-ID: <49679.c443505669@nixpkgs.nixlore.dev>
In-Reply-To: <49679@nixpkgs.nixlore.dev>
References: <49679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49679#issuecomment-443505669
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the manual the following would load other nvidia packages:

```
services.xserver.videoDrivers = [ "nvidiaLegacy340" ];
services.xserver.videoDrivers = [ "nvidiaLegacy304" ];
```

https://nixos.org/nixos/manual/#sec-x11-graphics-cards-nvidia
