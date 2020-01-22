From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM does not work
Date: Wed, 22 Jan 2020 22:41:30 +0000
Message-ID: <78286.c577420359@nixpkgs.nixlore.dev>
In-Reply-To: <78286@nixpkgs.nixlore.dev>
References: <78286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78286#issuecomment-577420359
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is might be a kernel issue [1]. Check `journalctl` of the last boot. As far as I know, there is no fix on 5.4 for that issue if it is that.

[1] https://bbs.archlinux.org/viewtopic.php?id=250765&p=5
