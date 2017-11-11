From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Sat, 11 Nov 2017 10:38:23 +0000
Message-ID: <29392.c343655645@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-343655645
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing, I rediscovered #25968; the module should probably add caribou to systemPackages to avoid this happening. I've also had some graphical glitches, not sure how to reproduce them though.
