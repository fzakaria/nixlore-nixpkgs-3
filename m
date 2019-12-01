From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub from release-19.09 fails to load on Dell XPS 7390 Developer Edition; grub from master works
Date: Sun, 01 Dec 2019 19:01:47 +0000
Message-ID: <72936.c560145431@nixpkgs.nixlore.dev>
In-Reply-To: <72936@nixpkgs.nixlore.dev>
References: <72936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72936#issuecomment-560145431
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mradke the X server didn't work for me until I switched to the latest kernel (`boot.kernelPackages = pkgs.linuxPackages_5_3`). This is on master; I haven't even tried with a release branch.
