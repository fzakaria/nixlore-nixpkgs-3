From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wireguard:_restart_on_failure\nAs_a_oneshot_ser?= =?utf-8?q?vice,_if_the_startup_f=E2=80=A6?=
Date: Thu, 30 May 2019 16:03:40 +0000
Message-ID: <61971.c497384135@nixpkgs.nixlore.dev>
In-Reply-To: <61971@nixpkgs.nixlore.dev>
References: <61971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61971#issuecomment-497384135
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure the resolution of whatever discussion we had was not anything resembling this PR, which should be reverted.

That's right. There was no solution at all when we discussed that, so the solution til a few days ago was:

https://github.com/sjau/nix-expressions/blob/master/wgStartFix.nix
