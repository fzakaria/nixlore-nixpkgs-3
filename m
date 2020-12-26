From: "SandwichChef" <SandwichChef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start X11 in Hyper-V VM because "no screen detected"
Date: Sat, 26 Dec 2020 09:19:59 +0000
Message-ID: <57290.c751337836@nixpkgs.nixlore.dev>
In-Reply-To: <57290@nixpkgs.nixlore.dev>
References: <57290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57290#issuecomment-751337836
X-GitHub-Login: SandwichChef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even using:
```services.xserver = { modules = [ pkgs.xorg.xf86videofbdev ]; videoDrivers = [ "hyperv_fb" ]; };```
It still doesn't work for me, are there any additional workarounds that any of you have had to use?
