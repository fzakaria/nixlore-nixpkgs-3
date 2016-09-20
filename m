From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: update default to use grub for UEFI as well
Date: Tue, 20 Sep 2016 09:02:13 +0000
Message-ID: <18731.c248244929@nixpkgs.nixlore.dev>
In-Reply-To: <18731@nixpkgs.nixlore.dev>
References: <18731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18731#issuecomment-248244929
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not too long ago I would have been all in favor of using grub everywhere, but now I'm not so sure. I kind of appreciate the simplicity of systemd-boot. The other two advantages you listed are about booting in BIOS mode, which don't really matter for modern UEFI systems, so I'm not sure if we should bring back all that grub complexity for those systems.

Also, I don't have the impression that grub is very actively maintained. The last release is from 2012...
