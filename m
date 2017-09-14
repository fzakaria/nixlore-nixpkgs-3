From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Predictable interface names changed in Qemu VMs
Date: Thu, 14 Sep 2017 07:16:47 +0000
Message-ID: <29197.c329395308@nixpkgs.nixlore.dev>
In-Reply-To: <29197@nixpkgs.nixlore.dev>
References: <29197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29197#issuecomment-329395308
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`enp*` still exist. I think the change is not in systemd but rather in the kernel / firmware presenting some additional information of the device that systemd now prefers. (Given that https://github.com/systemd/systemd/blob/master/src/udev/udev-builtin-net_id.c hasn't seen any major changes).
