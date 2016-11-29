From: "DonManley" <DonManley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Tue, 29 Nov 2016 22:28:19 +0000
Message-ID: <7696.c263720776@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-263720776
X-GitHub-Login: DonManley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue. Xorg doesn't start when `services.xserver.videoDrivers = [ "nvidia" ]`. "nvidiaBeta" does not work either. NVidia video card is "GT 630M". The laptop I'm trying this on has both NVidea and Intel video cards.  I'm trying to use make NVidia driver available for use with `bumblebee` and `optirun`. Perhaps, we are doing it wrong and this shouldn't be done though "services.xserver.videoDrivers"?
