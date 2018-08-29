From: "superm1" <superm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: do not wrap efi capsule
Date: Wed, 29 Aug 2018 11:04:39 +0000
Message-ID: <45719.c416913637@nixpkgs.nixlore.dev>
In-Reply-To: <45719@nixpkgs.nixlore.dev>
References: <45719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45719#issuecomment-416913637
X-GitHub-Login: superm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you follow the strict specifications yes ESP needs to be vfat.
Some manufacturers may add support for other filesystems however. This is rare though and none of the Linux installers will allow it unless you reuse an existing esp.

I think removing executable bit is fine.
