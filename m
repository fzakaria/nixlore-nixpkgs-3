From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Fri, 24 Aug 2018 19:02:12 +0000
Message-ID: <33686.c415852913@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-415852913
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thanks for testing!

A quick note: for both isos, the behaviour is supposed to be the same as there is no distinction as far as the bootloader is concerned.

I am really glad you tested this as otherwise this would have left our users in a dire situation!

@ilyaigpetrov quick question: can you confirm that this is **after** successfully using grub or is the error happening **before** being able to select a boot option? (This changes how I will approach the issue.)

EDIT: and could you confirm that this is the same behaviour as observed in #5829; that the computer on which "Booting in blind mode" is the one which went to a blank screen; and that the other computer worked on both. I mainly want to ensure there's no *actual regression*...
