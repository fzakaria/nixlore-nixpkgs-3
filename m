From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM crashes with `nixos kernel: QQmlThread[2129]: segfault at 0 ip 00007fb27bef93ea sp 00007fb2622494b0 error 4 in libQt5Qml.so.5.9.1[7fb27bdec000+3e0000]`
Date: Mon, 27 Nov 2017 11:06:50 +0000
Message-ID: <32072.c347150019@nixpkgs.nixlore.dev>
In-Reply-To: <32072@nixpkgs.nixlore.dev>
References: <32072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32072#issuecomment-347150019
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice that it worked. But that is weird, as that should be done automatically :/ 
It is not your fault, it is/was a problem of Qt that broke the caching stuff.

You can close the ticket by yourself (I can not do that).
