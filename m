From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM crashes with `nixos kernel: QQmlThread[2129]: segfault at 0 ip 00007fb27bef93ea sp 00007fb2622494b0 error 4 in libQt5Qml.so.5.9.1[7fb27bdec000+3e0000]`
Date: Sun, 26 Nov 2017 17:45:48 +0000
Message-ID: <32072.c347025714@nixpkgs.nixlore.dev>
In-Reply-To: <32072@nixpkgs.nixlore.dev>
References: <32072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32072#issuecomment-347025714
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use nixos-unstable. I have some software from a nixpkgs checkout (IntelliJ IDE updates, the moment they come out) and I have older SpiderOaks Groups installed that I build myself from RPM which my company provided. I am on 18.03pre121253.2f1a818d00, as stated in the first post.

The bug appeared right after the update I did today. I do update regularly, but infrequently, once every two months, or so.

That `qmlcache` directory is rather full of stuff. I will try purging later tomorrow and let you know.
