From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add "dm-snapshot" to kernelModules?
Date: Tue, 09 Jan 2018 12:18:42 +0000
Message-ID: <33646.c356268510@nixpkgs.nixlore.dev>
In-Reply-To: <33646@nixpkgs.nixlore.dev>
References: <33646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33646#issuecomment-356268510
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to boot my system by booting into a live USB OS, and then removing the snapshot `lvremove /dev/vg-nixos/lv-nixos-snapshot` and booting normally after that. But obviously I'd like the boot to work even if there are snapshots present.
