From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA freezes if xserver is not running
Date: Mon, 09 Mar 2020 12:59:26 +0000
Message-ID: <81359.c596509741@nixpkgs.nixlore.dev>
In-Reply-To: <81359@nixpkgs.nixlore.dev>
References: <81359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81359#issuecomment-596509741
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it help if I tried rebuilding NixOS with:
```
services.xserver.enable = false;
hardware.opengl.enable = true
```
?
