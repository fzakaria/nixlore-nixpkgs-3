From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libvirt, KVM USB redirection fails
Date: Sat, 20 Jan 2018 19:37:35 +0000
Message-ID: <27199.c359196595@nixpkgs.nixlore.dev>
In-Reply-To: <27199@nixpkgs.nixlore.dev>
References: <27199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27199#issuecomment-359196595
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run virt-manager with `sudo`  at the moment to workaround this issue. Not ideal either but at least I don't have to modify permissions manually.

Another problem I have is that USB auto redirection is not working. Can you confirm this? Manual redirection doesn't work well when flashing firmware to a device that intermittently reboots with a different device id.
