From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuilt and switched to NixOS 17.03 and rebooting results in "Unsupported bzimage"
Date: Sun, 19 Mar 2017 13:39:39 +0000
Message-ID: <24055.c287617341@nixpkgs.nixlore.dev>
In-Reply-To: <24055@nixpkgs.nixlore.dev>
References: <24055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24055#issuecomment-287617341
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the process got interrupted, perhaps some of the files in there are broken.  If possible, I'd personally try to clear the boot stuff and reinstall it anew by `nixos-rebuild`.
