From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pxelinux doesn't support UEFI
Date: Mon, 04 Jun 2018 19:21:00 +0000
Message-ID: <41403.c394468279@nixpkgs.nixlore.dev>
In-Reply-To: <41403@nixpkgs.nixlore.dev>
References: <41403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41403#issuecomment-394468279
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the NixOS netboot image support UEFI boot?  I did try netbooting NixOS (18.03) a few weeks ago with a pre-compiled iPXE UEFI loader. It started booting the kernel but failed to mount the initrd (kernel panic no root).
