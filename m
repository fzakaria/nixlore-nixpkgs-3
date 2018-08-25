From: "ilyaigpetrov" <ilyaigpetrov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Sat, 25 Aug 2018 08:05:43 +0000
Message-ID: <33686.c415951752@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-415951752
X-GitHub-Login: ilyaigpetrov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you confirm that this is after successfully using grub or is the error happening before being able to select a boot option?

I am able to successfully select an option from the list or edit boot parameters before the boot, after this I get the error. That's all I know.

> could you confirm that this is the same behaviour as observed in #5829; that the computer on which "Booting in blind mode" is the one which went to a blank screen; and that the other computer worked on both.

Yes, the problematic notebook is the same as in #5829, the other notebook works both with the grub and the old boot loader.

I have tried your new commits -- unfortunately they don't solve the issue.

P.S. Other linux distros (Lubuntu) on the problematic notebook show the same "error: no suitable video mode found" but after some seconds boot an X11 server or a terminal in high resolution (if I remember it correctly).
