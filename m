From: "nbardiuk" <nbardiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktop-managers/xterm: Disable by default
Date: Sun, 08 Sep 2019 11:45:29 +0000
Message-ID: <67355.c529195011@nixpkgs.nixlore.dev>
In-Reply-To: <67355@nixpkgs.nixlore.dev>
References: <67355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67355#issuecomment-529195011
X-GitHub-Login: nbardiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accidentally found this PR to learn that I need to enable xterm manually.

My setup uses `home-manager` to configure `i3wm` and doesn't have any DM enabled explicitly.

> So it seems, for users like @srhb that rely on xterm DE being default enabled they're unexpectedly greeted with their DM not starting their session. I think the release note could clarify this, but I think maybe it would be intuitive if, when there's no DE or WM and xserver is enabled, we turn on xterm.

How can we help other users who stumble on this issue so they don't have to search for PRs on github?
