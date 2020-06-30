From: "emilysnow2477" <emilysnow2477@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/bin/sh` & `/run/current-system/sw/bin/sh` is symlinked to a shell with bash-isms
Date: Tue, 30 Jun 2020 21:50:50 +0000
Message-ID: <74627.c652065042@nixpkgs.nixlore.dev>
In-Reply-To: <74627@nixpkgs.nixlore.dev>
References: <74627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74627#issuecomment-652065042
X-GitHub-Login: emilysnow2477
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still important to me, symlinking `/bin/sh` to something like dash would yield better system performance. Ubuntu has done this since version 6.10 (though the process for NixOS would undoubtedly be a bit different). 

https://wiki.archlinux.org/index.php/Dash#Use_DASH_as_/bin/sh
https://wiki.ubuntu.com/DashAsBinSh
https://askubuntu.com/questions/976485/what-is-the-point-of-sh-being-linked-to-dash
