From: "DmitryTsygankov" <DmitryTsygankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live cd chrashes when trying to install NixOS (live dvd version nixos-graphical-13.10.35450.912f584-x86_64-linux)
Date: Sat, 07 Jun 2014 19:15:15 +0000
Message-ID: <1224.c45418624@nixpkgs.nixlore.dev>
In-Reply-To: <1224@nixpkgs.nixlore.dev>
References: <1224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1224#issuecomment-45418624
X-GitHub-Login: DmitryTsygankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the latest minimal 64 bit live USB crashes with the same symptoms on my GeForce GTX 870M laptop, and I had to manually blacklist noveau before booting into it. So something did change, people now have to blacklist a different module, but it still doesn't work properly.
