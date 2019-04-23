From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon session crash after lock or suspend with multi-monitors
Date: Tue, 23 Apr 2019 15:07:06 +0000
Message-ID: <60082.c485843878@nixpkgs.nixlore.dev>
In-Reply-To: <60082@nixpkgs.nixlore.dev>
References: <60082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60082#issuecomment-485843878
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that unlock and resume works without external displays.

When trying to unlock, the display still remains dark. I have to go to a tty and back to tty 7, multiple times.

Same when bootet without external displays.

Now i saw the "This session is locked" when i go back to tty 7, some seconds later i get the login screen.
