From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID wrappers (i.e. `sudo`) do not work in FHSEnvs
Date: Tue, 04 Jun 2024 13:02:56 +0000
Message-ID: <69338.c2147483272@nixpkgs.nixlore.dev>
In-Reply-To: <69338@nixpkgs.nixlore.dev>
References: <69338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69338#issuecomment-2147483272
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we could build a sudo substitute on top of polkit?

This will actually exists soon: Systemd 256 adds support for [`run0`](https://www.freedesktop.org/software/systemd/man/devel/run0.html). You should be able to manually create your own "`run0`" using `systemd-run` already though if anyone wants to experiment.
