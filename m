From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Wed, 10 Jan 2018 15:12:53 +0000
Message-ID: <33686.c356631498@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-356631498
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `#nixos`:
```
[10:06:50] <andi-> Does refit work with serial consoles?
```
@andir has a good point, we can't move to a bootloader that can't support serial. [It *should* support serial, but it seems the author isn't making it a priority to ensure it works.](https://sourceforge.net/p/refind/discussion/general/thread/132b2741/)

I think this means that grub is a necessity for this purpose.
