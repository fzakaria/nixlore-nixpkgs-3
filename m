From: "michas2" <michas2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing NixOS on EFI based Intel NUC using USB stick does not output to VGA console
Date: Fri, 09 Nov 2018 12:32:06 +0000
Message-ID: <49511.c437346359@nixpkgs.nixlore.dev>
In-Reply-To: <49511@nixpkgs.nixlore.dev>
References: <49511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49511#issuecomment-437346359
X-GitHub-Login: michas2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In our case it is `NUC8i3BEH`.
On the box `lspci` says `VGA compatible controller: Intel Corporation Device 3ea5 (rev 01)` for VGA controller. @danieldk Which VGA controller is used by your box?
