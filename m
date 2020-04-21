From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System sound and pop-up notifications broken on 20.03 Beta
Date: Tue, 21 Apr 2020 05:43:12 +0000
Message-ID: <85559.c616964944@nixpkgs.nixlore.dev>
In-Reply-To: <85559@nixpkgs.nixlore.dev>
References: <85559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85559#issuecomment-616964944
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace This are my settings under that:

>   # Enable the X11 windowing system.
>   services.xserver.enable = true;
>   services.xserver.layout = "us";
>   services.xserver.xkbOptions = "eurosign:e";
>   services.xserver.libinput.enable = true; # Enable touchpad support.
>   services.xserver.videoDrivers = [ "nvidia" ]; # NVidia drivers
>   
>   # Enable the KDE Desktop Environment.
>   services.xserver.displayManager.sddm.enable = true;
>   services.xserver.desktopManager.plasma5.enable = true;
