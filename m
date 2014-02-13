From: "Raahul-Kumar" <Raahul-Kumar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Current nixos livedvd fails at stage 1 boot
Date: Thu, 13 Feb 2014 06:51:00 +0000
Message-ID: <1737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1737
X-GitHub-Login: Raahul-Kumar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I downloaded the current nixos dvd. 

http://releases.nixos.org/nixos/unstable/nixos-14.02pre39344.42c083d/

It fails to get past stage 1 boot. There is a fatal modprobe error "Scsi-wait-scan not found".

The hardware is an AMD FX-8350 Eight-Core system with a Gigabyte 990FXA-UD3 motherboard and a MSI r7850  video card. I have successfully installed Ubuntu 13.10 on this hardware, so linux does in fact work with this hardware.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1737
