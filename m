From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird draw artifacts with Nouveau and Plasma
Date: Sun, 04 Mar 2018 22:53:42 +0000
Message-ID: <36314.c370272096@nixpkgs.nixlore.dev>
In-Reply-To: <36314@nixpkgs.nixlore.dev>
References: <36314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36314#issuecomment-370272096
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had some issues with Nouveau drivers and Plasma aswell on a GTX 650. Ended up switching to proprietary nvidia drivers, which work without any problems so far, would love to use nouveau instead though!

`services.xserver.videoDrivers = [ "nvidia" ];`
