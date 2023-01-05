From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd secrets should be per-generation
Date: Thu, 05 Jan 2023 20:02:01 +0000
Message-ID: <85563.c1372672808@nixpkgs.nixlore.dev>
In-Reply-To: <85563@nixpkgs.nixlore.dev>
References: <85563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85563#issuecomment-1372672808
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR seems GRUB-specific, unless I'm missing something; you can encounter this issue using other initrd-secrets-supporting bootloaders like systemd-boot, so unfortunately I don't think it'd solve this issue entirely.
