From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-image: switch to use the common make-disk-image.nix
Date: Tue, 25 Apr 2017 18:39:30 +0000
Message-ID: <25197.c297125924@nixpkgs.nixlore.dev>
In-Reply-To: <25197@nixpkgs.nixlore.dev>
References: <25197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25197#issuecomment-297125924
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR as it is:
Test successfull (tested in region US West)

PR but with current qemu:
"message": "The VHD for disk 'nixosVMosdisk' with blob https://mfwestusimgtest.blob.core.windows.net/offloader-images/nixos-mayflower-osdisk-vm0.vhd has an unsupported virtual size of 30720.375 MB. The size must be a whole number in (MBs)."

PR with current qemu and force_size option:
Test successfull (tested in region US West)
