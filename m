From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wireguard:_restart_on_failure\nAs_a_oneshot_ser?= =?utf-8?q?vice,_if_the_startup_f=E2=80=A6?=
Date: Tue, 28 May 2019 19:40:14 +0000
Message-ID: <61971.c496659468@nixpkgs.nixlore.dev>
In-Reply-To: <61971@nixpkgs.nixlore.dev>
References: <61971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61971#issuecomment-496659468
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible this unit will need to be retried many times for an unknowable amount of time before it succeeds in resolving.
