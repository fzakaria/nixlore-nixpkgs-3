From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot mount xfs root partition with kernel 4.19 or later
Date: Wed, 30 Nov 2022 20:08:28 +0000
Message-ID: <59384.c1332681670@nixpkgs.nixlore.dev>
In-Reply-To: <59384@nixpkgs.nixlore.dev>
References: <59384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59384#issuecomment-1332681670
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boot with `boot.shell_on_fail` and check what's up in `dmesg`. I doubt this is a NixOS issue though.

If you have more concrete info and ideally a way we could reproduce this in a VM, please re-open the issue.
