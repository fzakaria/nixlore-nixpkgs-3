From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brscan4 scanimage segfault
Date: Fri, 10 Apr 2020 14:30:07 +0000
Message-ID: <84819.c612053852@nixpkgs.nixlore.dev>
In-Reply-To: <84819@nixpkgs.nixlore.dev>
References: <84819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84819#issuecomment-612053852
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible when you perform the scanimage the brscan3 is still part of the environment? 

I don't think so because I removed everything related to `brscan3` (I don't need it anymore). And when I removed the 'fix', I get the same segfault again.
I made sure to re-log-in every time I made a change.

Could it be that I have something plugged in via usb that matters?

In any case I'll try again without the fix and see if it breaks again.
