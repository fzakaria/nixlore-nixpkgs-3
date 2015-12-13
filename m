From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: long boot time on NixOS 15.09
Date: Sun, 13 Dec 2015 18:30:32 +0000
Message-ID: <11650.c164286078@nixpkgs.nixlore.dev>
In-Reply-To: <11650@nixpkgs.nixlore.dev>
References: <11650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11650#issuecomment-164286078
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you happen to have `/boot` on an XFS filesystem by any chance? I have one machine which takes extremely long in GRUB and I've once seen it spam tons of XFS-related messages before the kernel. (The hardware is an old, crappy netbook though, so it could be a firmware/BIOS related things as well...)
