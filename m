From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Sat, 07 Jul 2018 13:50:58 +0000
Message-ID: <32588.c403217152@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-403217152
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also hit this.  I have recently migrated from 17.09 to 18.03, and booting fails with
the `open_ctree` failed and `-5` error code for the btrfs root file system.  Will try the various fixes described here and report back which worked.
