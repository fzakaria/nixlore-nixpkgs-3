From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: build vmhgfs-fuse
Date: Fri, 03 Feb 2017 02:28:46 +0000
Message-ID: <22364.c277148141@nixpkgs.nixlore.dev>
In-Reply-To: <22364@nixpkgs.nixlore.dev>
References: <22364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22364#issuecomment-277148141
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I meant the NixOS config module. Does anything need to change there?
Or if not, how does one use this?
On Fri, Feb 3, 2017 at 03:27 Chris Forno <notifications@github.com> wrote:

> The module was not being built previously (--without-kernel-modules in
> the configure flags) and that hasn't changed, if that's what you're asking.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/22364#issuecomment-277147958>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKPwypCkr7_IwVgoGle0nSauBW0F2Cks5rYpCTgaJpZM4L0zDX>
> .
>
