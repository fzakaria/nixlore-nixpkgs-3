From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Mon, 18 Dec 2017 01:27:22 +0000
Message-ID: <32588.c352303856@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-352303856
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikervagyok i just looked at my comment in the bcachefs PR. There i wrote that mounting a bcachefs raid over 2 disks takes 22 seconds manually, but times out at boot. So it's at least a similar problem, maybe the same.

I have the issue with kernel 4.9.66. I can also test other versions.

Your issue seams to be different since the message is not "Timed out waiting for device". Maybe create another issue or search google before.
