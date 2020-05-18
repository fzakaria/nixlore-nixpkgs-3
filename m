From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[20.03]_dovecot:_v2.3.9.3_=E2=86=92_v2.3.10.1?=
Date: Mon, 18 May 2020 17:37:18 +0000
Message-ID: <88081.c630333367@nixpkgs.nixlore.dev>
In-Reply-To: <88081@nixpkgs.nixlore.dev>
References: <88081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88081#issuecomment-630333367
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a lot of patches to backport; the [security advisory](https://dovecot.org/pipermail/dovecot-news/2020-May/000438.html) only advises upgrading without any recommendations of what patches are safe to backport. Maybe it'd be better to just bump to v2.3.10.1 on stable too?
