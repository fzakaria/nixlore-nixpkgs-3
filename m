From: "MHOOO" <MHOOO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM crashes with `nixos kernel: QQmlThread[2129]: segfault at 0 ip 00007fb27bef93ea sp 00007fb2622494b0 error 4 in libQt5Qml.so.5.9.1[7fb27bdec000+3e0000]`
Date: Sun, 03 Dec 2017 08:42:52 +0000
Message-ID: <32072.c348749404@nixpkgs.nixlore.dev>
In-Reply-To: <32072@nixpkgs.nixlore.dev>
References: <32072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32072#issuecomment-348749404
X-GitHub-Login: MHOOO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a similar issue today, where sddm (& lightdm) were unable to be used together with plasma 5 (sddm greeter stayed black, whereas lightdm simply fallback to none+xmonad) . 

Deleting the qmlcache dir solved this for me.
