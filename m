From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon session crash after lock or suspend with multi-monitors
Date: Tue, 23 Apr 2019 12:29:07 +0000
Message-ID: <60082.c485781785@nixpkgs.nixlore.dev>
In-Reply-To: <60082@nixpkgs.nixlore.dev>
References: <60082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60082#issuecomment-485781785
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to enable core dumps, but the documentation is not clear how to do. https://github.com/NixOS/nixpkgs/issues/60088

I don't get coredumps after applying the changes and rebooting.

But when locked, the system don't reacts on keaboard input, mouse or touchpad interaction. Only clicking the power button let the device shut down.

Suspending still let the session crash. But no core dump.
