From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEMU has no option to be compiled w/ GTK support
Date: Wed, 01 Nov 2017 00:29:47 +0000
Message-ID: <30889.c340945414@nixpkgs.nixlore.dev>
In-Reply-To: <30889@nixpkgs.nixlore.dev>
References: <30889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30889#issuecomment-340945414
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So my snippet doesn’t work on my 17.03, either. =(

Thank you for the effort, @dtzWill! ♥

I just applied your patch directly to my 83706dd49f4 system and it didn't work.

It might be worth adding that configure flag to it, for further tests. Then `./configure` fails early and we don’t have to wait for the whole compilation.
