From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.09.2253.559ebb7ed02 image, both minimal and graphical, fail installation with: `changing mode of '/nix/store/[...]-update-users-groups.pl' to 100444: Read-only file system`
Date: Sat, 02 Dec 2017 18:40:32 +0000
Message-ID: <32242.c348711347@nixpkgs.nixlore.dev>
In-Reply-To: <32242@nixpkgs.nixlore.dev>
References: <32242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32242#issuecomment-348711347
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to compare machines that build [nixos.iso_minimal](https://hydra.nixos.org/job/nixos/unstable-small/nixos.iso_minimal.x86_64-linux) and machines that run [nixos.tests.installer.simple](https://hydra.nixos.org/job/nixos/unstable-small/nixos.tests.installer.simple.x86_64-linux). These sets are almost disjoint (with `wendy` and `52.91.90.209` building and `lucifer` and `packet-t2-4` testing), however occasionally the testing machines do build an iso, and the installer on the iso works, e.g. https://hydra.nixos.org/build/65178276 from two days ago.
