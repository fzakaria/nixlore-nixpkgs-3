From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Tue, 06 Feb 2018 03:00:24 +0000
Message-ID: <33686.c363295097@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-363295097
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Update ♯4*

![20180205215541](https://user-images.githubusercontent.com/132835/35839613-5b2248a4-0abf-11e8-9fe4-0afb8c923556.png)

I have re-worked the grub menuentry generation to allow building new options while not repeating the code. This makes it possible to add a submenu with entries. I have added two demo entries that add `video=_____` command line parameters to [force the KMS resolution](https://wiki.archlinux.org/index.php/Kernel_mode_setting#Forcing_modes_and_EDID). It should be possible, also, to add different entries for different behaviours as needed. (E.g. black on white text, activate other accessibility options.)
