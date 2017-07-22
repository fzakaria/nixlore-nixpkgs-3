From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu.conf doesn't point to UEFI
Date: Sat, 22 Jul 2017 15:31:37 +0000
Message-ID: <25209.c317191010@nixpkgs.nixlore.dev>
In-Reply-To: <25209@nixpkgs.nixlore.dev>
References: <25209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25209#issuecomment-317191010
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hyphon81: Weird. I'm on NixOS 17.03.git.7b390ba. That's just a few commits later and I don't see anything relevant to that issue in this commit range.

I did this:

virt-manger > File > New Virtual Machine > Select "Local install media (ISO image or CDROM)" > Forward > Select ISO image (Ubuntu 16.04)  > Forward > Forward > Forward > Click "Customize configuration before install"

(The difference between the above steps and OP is that I use "Local install media" instead of "Network boot" and don't deselect "Enable storage". I don't think that should affect the outcome.)

In the "Customize configuration before install" step I'm able to switch between BIOS and UEFI.
