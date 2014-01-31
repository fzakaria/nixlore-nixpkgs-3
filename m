From: "MoritzMaxeiner" <MoritzMaxeiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update VirtualBox (and implicitly VirtualBox Guest Additions) to 4.3.6 a...
Date: Fri, 31 Jan 2014 16:03:59 +0000
Message-ID: <1637.c33806564@nixpkgs.nixlore.dev>
In-Reply-To: <1637@nixpkgs.nixlore.dev>
References: <1637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1637#issuecomment-33806564
X-GitHub-Login: MoritzMaxeiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why?

As far as I understand it, VirtualBox changed options for their CLI tools from 4.2 to 4.3.
I could, however, not find a complete list of these and haven't had the time to create one by diffing the sources and sorting through the result. The one option I know about for sure is that "sataportcount" changed to "portcount" and after updating nixops with that, it seemed to work (barring the fact, that for some reason the "trivial" named 13.10 example from the nixopts page wouldn't boot for me).

I would appreciate if someone who's using nixops could test this and tell me if this is already it, or what errors they get (with Virtualbox 4.3.6 installed):
http://sprunge.us/cFWa
