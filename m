From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpaste:_3.16.3_=E2=86=92_3.18.2?=
Date: Sun, 06 Dec 2015 07:54:18 +0000
Message-ID: <11468.c162285454@nixpkgs.nixlore.dev>
In-Reply-To: <11468@nixpkgs.nixlore.dev>
References: <11468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11468#issuecomment-162285454
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are talking about 3.18.3, it doesn't exist yet. What happened is that this nix file got copied from the 3.16 directory (where there is a gpaste 3.16.3) to the 3.18 directory without any change. Before my patch, it is just not possible to get gpaste on gnome 3.18.
