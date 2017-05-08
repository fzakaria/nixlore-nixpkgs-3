From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS Event Daemon Service Not Working - error (Reason: Invalid argument)
Date: Mon, 08 May 2017 08:35:33 +0000
Message-ID: <25566.c299806681@nixpkgs.nixlore.dev>
In-Reply-To: <25566@nixpkgs.nixlore.dev>
References: <25566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25566#issuecomment-299806681
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding starting at boot. It looks like `/etc/systemd/system/zfs.target.wants/` is not created by nixos.
