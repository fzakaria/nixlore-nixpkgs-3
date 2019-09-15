From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.mutter does not compile on i686-linux
Date: Sun, 15 Sep 2019 16:04:13 +0000
Message-ID: <51133.c531577699@nixpkgs.nixlore.dev>
In-Reply-To: <51133@nixpkgs.nixlore.dev>
References: <51133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51133#issuecomment-531577699
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does compile on Fedora 29. Could it be related to this difference in configure flags: `--enable-compile-warnings=maximum`? Here is the link to full spec file: https://src.fedoraproject.org/rpms/mutter/blob/f29/f/mutter.spec

P.S. Debian used `--enable-compile-warnings` which is the same as `yes`. Actually, there are just three different states: `no` / `yes` / `error` (default). Everything else is the same as `yes`.
