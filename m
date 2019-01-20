From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default grub2 installer doesn't install correctly on macbook pro
Date: Sun, 20 Jan 2019 13:38:37 +0000
Message-ID: <54372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54372
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe there aren't many people who install NixOS on macbook pro but I think it worth a mention. The grub installer doesn't copy the efi file to `${efiSysMountPoint}/EFI/BOOT/BOOTX64.EFI` as systemd-boot do, so mbp can't detect it and can't boot. Have to manually make a copy now.

Update: I'm using MacBook Pro late 2016 with touchbar, i.e. MacBook Pro 13,2 with touchbar, don't know about other MBPs...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54372
