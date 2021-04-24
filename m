From: "jbenden" <jbenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtIO SCSI kernel module not detected by nixos-generate-config
Date: Sat, 24 Apr 2021 20:07:38 +0000
Message-ID: <76980.c826146768@nixpkgs.nixlore.dev>
In-Reply-To: <76980@nixpkgs.nixlore.dev>
References: <76980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76980#issuecomment-826146768
X-GitHub-Login: jbenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran across this issue, too.

For the file  https://github.com/NixOS/nixpkgs/blob/7b2982e22eb3ca5016161abc0946f88bb43b1e09/nixos/modules/installer/tools/nixos-generate-config.pl#L187, the vendor ID is still correct but the device ID is `0x1048`.
