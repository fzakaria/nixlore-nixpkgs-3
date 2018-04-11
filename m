From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kwin segfaults on trunk
Date: Wed, 11 Apr 2018 12:32:06 +0000
Message-ID: <38752.c380434940@nixpkgs.nixlore.dev>
In-Reply-To: <38752@nixpkgs.nixlore.dev>
References: <38752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38752#issuecomment-380434940
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same behavior on migrating from 17.09 -> 18.03. At every login into 18.03 -> no window decorations.

I looked at logs closely couple of times, and found nothing.

By thinking - determined that kwin was failing.

After that in 18.03 session I ran `kwin_x11` once. KDE updated data somewhere, and it works smooth from that moment.

P.S.

Over years I had a bunch of this KDE problems on Arch Linux.
Often when KDE updates to significant version - something major (kwin, plasmashell) falls at startup.
It falls, until you run it once manually - and then system clicks into the stable state.

Until it is affecting you - you have no working DE to bugreport from.
Once you fixed it - you have nothing to bugreport.
