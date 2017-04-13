From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pinentry_mac: use xcbuild
Date: Thu, 13 Apr 2017 01:23:11 +0000
Message-ID: <24838.c293751000@nixpkgs.nixlore.dev>
In-Reply-To: <24838@nixpkgs.nixlore.dev>
References: <24838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24838#issuecomment-293751000
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does it work for pinentry if it only supports cocoatouch?

> On Apr 12, 2017, at 21:13, Matthew Justin Bauer <notifications@github.com> wrote:
>
> Looks good to me if no one has anything to fix.
>
> Some notes on xib2nib:
>
> it only supports "CocoaTouch" layouts and storyboards not "Cocoa"
> we can get it working eventually, but there isn't much documentation on it.
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
