From: "BenjaminLudwigSAP" <BenjaminLudwigSAP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools doesn't enable display autoscaling on Wayland
Date: Mon, 19 Oct 2020 13:23:33 +0000
Message-ID: <45751.c712153513@nixpkgs.nixlore.dev>
In-Reply-To: <45751@nixpkgs.nixlore.dev>
References: <45751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45751#issuecomment-712153513
X-GitHub-Login: BenjaminLudwigSAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched channels to 20.09beta1083 and noticed something curious:
The screen scaling bug still occurs, but *only* when I have `displayManager.gdm.enable = true;`

@hedning, @jtojnar, @worldofpeace, @dasj19, this seems to be an issue with gdm.
