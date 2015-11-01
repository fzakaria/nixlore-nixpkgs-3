From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install Nix on Mac OS X (10.10.5 or 10.11.1) - dyld error
Date: Sun, 01 Nov 2015 16:25:15 +0000
Message-ID: <10765.c152841616@nixpkgs.nixlore.dev>
In-Reply-To: <10765@nixpkgs.nixlore.dev>
References: <10765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10765#issuecomment-152841616
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had `build-use-chroot = true` from a previous install in `/etc/nix/nix.con` and changing that to `false` fixed this issue.
