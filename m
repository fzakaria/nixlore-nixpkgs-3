From: "emanueleperuffo" <emanueleperuffo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus: all files in sftp mountpoint are application/octet-stream
Date: Mon, 04 Nov 2019 13:53:27 +0000
Message-ID: <70236.c549363007@nixpkgs.nixlore.dev>
In-Reply-To: <70236@nixpkgs.nixlore.dev>
References: <70236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70236#issuecomment-549363007
X-GitHub-Login: emanueleperuffo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across issue #48665.

I tried, as suggested, to close all network shares, run `systemctl --user stop gvfs-daemon.service` and reopen the network shares. After this everything works as expected.
