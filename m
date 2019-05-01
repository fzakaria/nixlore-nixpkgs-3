From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (Acer predator Triton 500) 3 minute systemd timeout and trackpad suddenly no longer working after a update
Date: Wed, 01 May 2019 06:24:27 +0000
Message-ID: <60591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60591
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hi there, sorry for short and not so well formed issue as I'm on a holiday and have to write from my phone and my laptop is now useless in terms of software. 

The problem started when I used nixos-rebuild upgrade to upgrade the system and suddenly, after a reboot, there was a 3 minute timeout from systems at what I remembered was "complete device initialization" 

After hours of figuring out what it is I couldn't get it to work. I removed packages and services to make sure it wasn't my fault for messing up the config file.

Nothing worked so I decided to do a clean install, but yesterday I downloaded the latest nixos iso and it still did the same thing! Straight from the live usb. I just copied the iso to usb with `dd` and started the display manager, when it waited again before it started and then the trackpad was still not work. I tried Googling everywhere but no one seems to have this problem recently. The stupid thing is that it used to work fine a week ago. I tried the tails iso and it worked fine also with trackpad. 

Can anyone help me out so that I am not forced to move to another distro? Thanks! 

### Steps to reproduce

- Get a laptop that has this problem (Acer predator Triton 500 and maybe more) 

- run the nixos iso and start the display manager 


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

I can't paste the results right now as there is no way to copy paste. I can't set up my wifi anymore as I accidentally removed the driver for it while messing with the configuration.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60591
