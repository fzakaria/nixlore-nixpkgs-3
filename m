From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: EFI Integration
Date: Thu, 31 Oct 2013 23:07:59 +0000
Message-ID: <1156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1156
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we can upgrade the kernel for the next release, we can fully support EFI install and boot as part of the standard release. This involves a few tasks:
- [x] Update the default kernel to 3.10
- [x] Merge `iso_efi` into the base ISOs
- [x] Fully document the EFI install process
- [x] Investigate if there's any way to boot from virtio using qemu's EFI mode to fix the automated tests
- [x] Investigate if multiple system profiles can be made to work with gummiboot
- [x] Provide a way to do an efi install from a thumb drive (patch unetbootin to update gummiboot LABEL or provide a dd'able disk image)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1156
