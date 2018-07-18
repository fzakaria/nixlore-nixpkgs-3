From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_linux-hardkernel:_4.14.47-139_->_4.14.55-146._A?= =?utf-8?q?dditionally,_use_vendo=E2=80=A6?=
Date: Wed, 18 Jul 2018 21:18:55 +0000
Message-ID: <43637.c406077729@nixpkgs.nixlore.dev>
In-Reply-To: <43637@nixpkgs.nixlore.dev>
References: <43637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43637#issuecomment-406077729
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👍 yeah, I remember seeing this myself at some point, though I think I ended up disabling something more specific?  I'm not near my XU4 to check right now, but I _might_ have just disabled `CONFIG_MALI_GATOR_SUPPORT` to get everything to build?  I can test tomorrow evening and report back.
