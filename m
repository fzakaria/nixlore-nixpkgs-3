From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS Event Daemon Service Not Working - error (Reason: Invalid argument)
Date: Sun, 07 May 2017 09:18:59 +0000
Message-ID: <25566.c299692535@nixpkgs.nixlore.dev>
In-Reply-To: <25566@nixpkgs.nixlore.dev>
References: <25566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25566#issuecomment-299692535
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually the systemd service from upstream is overridden, but it was renamed upstream:
and is now called `zfs-zed`.
