From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM crashes with `nixos kernel: QQmlThread[2129]: segfault at 0 ip 00007fb27bef93ea sp 00007fb2622494b0 error 4 in libQt5Qml.so.5.9.1[7fb27bdec000+3e0000]`
Date: Mon, 27 Nov 2017 10:55:11 +0000
Message-ID: <32072.c347147296@nixpkgs.nixlore.dev>
In-Reply-To: <32072@nixpkgs.nixlore.dev>
References: <32072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32072#issuecomment-347147296
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr Purging the `qmlcache` has made SLIM work for me again. I guess you could close the ticket.

Anything wrong or problematic about my update strategy (as outlined in my previous comment)?
