From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sun, 03 Jan 2021 23:00:02 +0000
Message-ID: <63720.c753688685@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-753688685
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, as far as I can tell from reading this thread, all the necessary fixes have been applied for booting NixOS from USB. But although I can boot the ordinary Raspberry Pi OS image from SD and USB, the RPi4 image built by Hydra (https://hydra.nixos.org/job/nixos/trunk-combined/nixos.sd_image_raspberrypi4.aarch64-linux) only boots from SD for me. Are there still more changes needed for that image to work with USB boot?
