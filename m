From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: Matlab
Date: Wed, 16 Oct 2024 10:06:20 +0000
Message-ID: <56887.c2416338158@nixpkgs.nixlore.dev>
In-Reply-To: <56887@nixpkgs.nixlore.dev>
References: <56887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56887#issuecomment-2416338158
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently trying to run Maltab on NixOS and sure, having a package would be awesome, but is quite challenging. Maybe instead of using the installer, one could use [mpm](https://www.mathworks.com/help/install/ug/matlab-package-manager.html) or build a flake which works with mpm to make versioning easier.
Furthermore, even tho not elegant, one can run Matlab using a docker container on their system! Their ["guide"](https://hub.docker.com/r/mathworks/matlab) on the docker hub page is quite comprehensive, but look up the mathworks page and the GitHub page of the project. They support X11 from the container, using your browser, and VNC (browser and client).
Hope this helps someone while waiting for a better solution 🤙🏻
