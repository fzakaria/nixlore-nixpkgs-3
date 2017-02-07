From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.services.<foo>.path and buildInput hooks?
Date: Tue, 07 Feb 2017 12:25:27 +0000
Message-ID: <22498.c277984000@nixpkgs.nixlore.dev>
In-Reply-To: <22498@nixpkgs.nixlore.dev>
References: <22498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22498#issuecomment-277984000
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not saying they would, but we often merge build and "actually work"
functionality in there. Before we added python.withPackages a little while
ago, how would you add a python package to the scope of a systemd service?
The hook adds to the PYTHONPATH.
On Tue, Feb 7, 2017 at 07:22 Nikolay Amiantov <notifications@github.com>
wrote:

> That's a bit strange. Why would anyone want to have a build environment (
> setup.sh and stuff) in a systemd service?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/22498#issuecomment-277983161>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKP2ISlBra0zuzFGS3p1JpL3iPntQgks5raGHvgaJpZM4L4Up3>
> .
>
