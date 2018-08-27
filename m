From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks: 2.7.7 -> 2.8.0
Date: Mon, 27 Aug 2018 21:03:24 +0000
Message-ID: <45533.c416367926@nixpkgs.nixlore.dev>
In-Reply-To: <45533@nixpkgs.nixlore.dev>
References: <45533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45533#issuecomment-416367926
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the extra modules (iSCSI, btrfs, LVM, bache, VDO,...) are enabled. Same for our current version. Since adding extras would increase closure size let's keep it that way unless someone actually requests them :smile:
